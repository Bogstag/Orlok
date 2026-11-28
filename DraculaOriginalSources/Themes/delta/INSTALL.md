### [Delta](https://dandavison.github.io/delta)

#### Install using Git

If you are a git user, you can install the theme and keep up to date by cloning the repo:

```bash
git clone https://github.com/dracula/delta.git
```

#### Install manually

Download using the [GitHub `.zip` download](https://github.com/dracula/delta/archive/main.zip) option and unzip them.

#### Activating theme

1. Add the following entry in your gitconfig:

```gitconfig
[include]
    path = /PATH/TO/delta/dracula.gitconfig
```

1. Then, add your chosen colour theme to your features list:

```gitconfig
[delta]
    features = dracula
    side-by-side = true
```

1. Boom! It's working ✨
