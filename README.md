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

## Content

**Creating a new post**

There are four post types:

```sh
hugo new content articles/my-post.md
hugo new content essays/my-essay.md
hugo new content field-notes/my-note.md
hugo new content links/my-link.md
```

**Highlight/star a post**

Add `pinned = true` to a post's front matter to pin it to the top of post lists with a star (☆). Remove it or set `pinned = false` to unpin.

```toml
+++
title = 'My Post'
pinned = true
+++
```
