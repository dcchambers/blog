default:
    @just --list

# Commit changes to the Now page and optionally push them
now-commit:
    @./scripts/now-commit.sh

# Sync the Now page to dakota.omg.lol (requires OMG_KEY)
now-sync:
    @./scripts/now-sync.sh
