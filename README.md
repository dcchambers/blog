# Blog

A blog rewrite, from Ruby to Go with a brand new design.

Old repo: https://github.com/dcchambers/dcchambers.github.io

## Local Development

**Install Hugo (managed with [Mise](https://mise.jdx.dev/))**

```sh
mise install
```

**Start the server**

```sh
hugo server -D
```

**Build for production**

```sh
hugo
```

- Output is written to `public/`.

**Create a new post**

```sh
hugo new content posts/my-post.md
```
