# VerusCodebases

A collection of Verus-verified Rust projects for reference and analysis. Repos live on disk but are not tracked by git — only this README, `codebases.txt`, and `scripts/` are committed.

## Setup

Clone all repositories from `codebases.txt`:

```bash
./scripts/gitclone.sh
```

Skips repos that already exist. Edit `codebases.txt` to add or remove URLs (one per line; `#` comments ignored).

## Counting LOC

```bash
./scripts/countloc.sh
```

Uses [veracity-count-loc](https://github.com/briangmilnes/veracity) for spec/proof/exec breakdown.

## Tracked files

| File | Purpose |
|------|---------|
| `codebases.txt` | GitHub URLs, one per line |
| `scripts/gitclone.sh` | Clone all repos from codebases.txt |
| `scripts/countloc.sh` | Run veracity-count-loc on all repos |
