# GAY Engine plugins

The official plugins of [GAY Engine](https://github.com/Bogay/ysengine) that don't come with the
engine, and the [registry](https://gay-engine-website.bogay.workers.dev/docs/plugins/) that lists them.

| Plugin | What it does |
|---|---|
| [`ldtk-import`](plugins/ldtk-import/) | An editor tool that turns [LDtk](https://ldtk.io) projects into scenes, tilesets and entities. |
| [`aseprite-import`](plugins/aseprite-import/) | An editor tool that turns [Aseprite](https://www.aseprite.org) sprite-sheet exports into an atlas, clips and nine-slice regions. |

## Installing one

The editor offers a plugin when the project you open has files for it. By hand:

```bash
gay pkg add --editor reg:gay-engine-website.bogay.workers.dev/ldtk-import \
  --registry https://raw.githubusercontent.com/Bogay/gay-plugins/main
```

`gay pkg update --editor` takes a newer version, and `gay pkg remove --editor ldtk-import` removes it.
GAY Engine 0.7 and older have both importers built in and leave these out.

## What is here

- `plugins/<name>/` is the source of each plugin.
- `index.json`, `index/` and `files/` are the registry, which `gay pkg publish` writes. A published
  file never changes; the engine knows it by its hash.
- `tests/` and `check.sh` test the plugins in the engine's own editor.

## Changing a plugin

1. Change it in `plugins/<name>/`, and its test in `tests/<name>.ys`.
2. Run `./check.sh ../ysengine`, with a checkout of the engine that you built. CI runs it on the newest
   release.
3. Open a pull request. Leave the registry's files alone: a new version is published after the merge.

## Publishing a version

Only the owner of the plugins' domain can, on the computer that has its key:

1. Raise `version:` in the plugin's `plugin.yaml`.
2. Run `gay pkg publish plugins/<name> --registry .`, then commit `index.json`, `index/` and `files/`.
3. Copy `index.json` to `crates/gay-packages/official.json` in the engine, so that its next release offers the
   new version.

MIT licence. The sample projects in `tests/ldtk/` are LDtk's own (MIT, `tests/ldtk/README.md`).
