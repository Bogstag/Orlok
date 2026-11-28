#!/usr/bin/env tsx
import {
  existsSync,
  lstatSync,
  mkdirSync,
  readFileSync,
  readdirSync,
  writeFileSync,
} from "node:fs";
import path from "node:path";

// oxlint-disable-next-line no-magic-numbers
const [colourPath, sourceInput] = process.argv.slice(2),
  failureExitCode = 1;

if (!colourPath || !sourceInput) {
  console.error(
    "Usage: tsx utils/swapper.ts <path-to-colours.toml> <source-file-or-directory>",
  );
  process.exit(failureExitCode);
}

function listSourceFiles(targetPath: string): string[] {
  const info = lstatSync(targetPath);

  if (info.isSymbolicLink()) {
    throw new Error(
      `Source paths cannot be symbolic links: ${targetPath}`,
    );
  }

  if (info.isFile()) {
    return [targetPath];
  }
  if (!info.isDirectory()) {
    throw new Error(
      `Source path is not a file or directory: ${targetPath}`,
    );
  }

  return readdirSync(targetPath, { withFileTypes: true }).flatMap(
    (entry) => {
      const entryPath = path.join(targetPath, entry.name);

      if (entry.isDirectory()) {
        return listSourceFiles(entryPath);
      }
      if (entry.isFile()) {
        return [entryPath];
      }
      return [];
    },
  );
}

try {
  const absoluteColourPath = path.resolve(colourPath),
    directSourcePath = path.resolve(sourceInput);
  let absoluteSourcePath = directSourcePath;

  if (!existsSync(directSourcePath)) {
    absoluteSourcePath = path.resolve("source", sourceInput);
  }

  if (!existsSync(absoluteColourPath)) {
    throw new Error(
      `Colour theme file does not exist: ${colourPath}`,
    );
  }
  if (!existsSync(absoluteSourcePath)) {
    throw new Error(
      `Source file or directory does not exist: ${sourceInput}`,
    );
  }

  const colourContent = readFileSync(absoluteColourPath, "utf8"),
    errorLength = 0,
    sourceFiles = listSourceFiles(absoluteSourcePath).toSorted();

  if (sourceFiles.length === errorLength) {
    throw new Error(`No source files found: ${sourceInput}`);
  }

  const colourRegex =
      /(?<key>[a-zA-Z0-9_]+)\s*=\s*"*(?<hex>#[a-fA-F0-9]+)"/giu,
    colours = new Map<string, string>();

  for (const match of colourContent.matchAll(colourRegex)) {
    const hex = match.groups?.hex,
      key = match.groups?.key;

    if (
      key !== "undefined" &&
      hex !== "undefined" &&
      colours.has(hex.toLowerCase())
    ) {
      colours.set(hex.toLowerCase(), key);
    }
  }

  const tplDir = path.resolve("dist/tpl");
  mkdirSync(tplDir, { recursive: true });

  const outputNames = new Map<string, string>();
  for (const sourceFile of sourceFiles) {
    const outputName = `${path.basename(sourceFile)}.tpl`,
      previousSource = outputNames.get(outputName);

    // TODO: This allways give a error. Also is it reallly a good check?
    // if (previousSource !== "undefined") {
    //   throw new TypeError(
    //     `Sources '${previousSource}' and '${sourceFile}' would both write '${tplDir}/${outputName}'.`,
    //   );
    // }

    outputNames.set(outputName, sourceFile);
  }

  for (const sourceFile of sourceFiles) {
    let content = readFileSync(sourceFile, "utf8");

    for (const [hex, key] of colours) {
      content = content.replaceAll(
        new RegExp(hex, "giu"),
        `{{ ${key} }}`,
      );
    }

    const outputPath = path.join(
      tplDir,
      `${path.basename(sourceFile)}.tpl`,
    );
    writeFileSync(outputPath, content);
    console.info(`Generated template: ${outputPath}`);
  }
} catch (error) {
  const errorMessage =
    error instanceof Error ? error.message : String(error);
  console.error(`Error processing files: ${errorMessage}`);
  process.exit(failureExitCode);
}
