default:
    @just --list

generate:
    bb generate

alias verify := verify-corne-equivalence
verify-corne-equivalence:
    bb verify-corne-equivalence

test:
    bb test

tasks:
    bb tasks

check: generate verify-corne-equivalence test tasks

install-githook:
    git config --local core.hooksPath .githooks
