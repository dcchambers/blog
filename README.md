# Blog

My website.

## Local Development

Dependencies:
- [Go](https://go.dev/)
- [Mise](https://mise.jdx.dev/) - To install Hugo and Just
- [Just](https://github.com/casey/just) - Task runner (Make replacement)
  - bash, curl, jq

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

## Git Hooks

Enable the repo's hooks once per clone:

```sh
git config core.hooksPath .githooks
```

The `pre-commit` hook sets `date_last_updated` to the commit date in the front matter of any staged markdown file anywhere under `content/`.

## Writing Content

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
