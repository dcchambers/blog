# Blog

A blog rewrite, from Ruby (Jekyll) to Go (Hugo) with a new design.

Old repo: https://github.com/dcchambers/dcchambers.github.io

## Local Development

**Install Hugo (via [Mise](https://mise.jdx.dev/))**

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
hugo new content articles/my-post.md
hugo new content essays/my-essay.md
hugo new content field-notes/my-note.md
hugo new content links/my-link.md
```
