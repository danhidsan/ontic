#!/usr/bin/env bash
set -euo pipefail

repo=https://github.com/danhidsan/ontic.git
skills=(discovery extract specify implement)
stage=./.ontic-install
created_links=()
created_dirs=()
created_technical=false
activating=false
finished=false

fail() { echo "Ontic: $*" >&2; exit 1; }
exists() { [[ -e $1 || -L $1 ]]; }

cleanup() {
    local status=$? path i
    trap - EXIT
    trap '' HUP INT TERM
    if "$activating" && [[ ! -d $stage/new && -d .ontic ]]; then
        finished=true
    fi
    if ! "$finished"; then
        if "$created_technical"; then
            rm -f -- technical.md
        fi
        for path in "${created_links[@]+"${created_links[@]}"}"; do
            rm -f -- "$path"
        done
        if [[ -d $stage/previous && ! -e .ontic ]]; then
            mv "$stage/previous" .ontic
        fi
        for ((i=${#created_dirs[@]}-1; i>=0; i--)); do
            rmdir "${created_dirs[i]}" 2>/dev/null || true
        done
    fi
    rm -rf -- "$stage"
    exit "$status"
}

# Exporta únicamente el harness de un commit del repositorio de distribución.
export_harness() {
    local revision=$1 target=$2
    mkdir "$target"
    git -C "$stage/git" archive "$revision:harness" | tar -xf - -C "$target"
    [[ ! -e $target/VERSION && ! -L $target/VERSION ]] || fail "VERSION está reservado."
    if [[ -n $(find "$target" -type l -print) ]]; then
        fail "El paquete contiene enlaces simbólicos inesperados."
    fi
    echo "$revision" > "$target/VERSION"
}

install_ontic() {
    local ref=refs/heads/main revision previous file skill path
    [[ $# -le 1 ]] || fail "Uso: bash install.sh [tag]"
    if [[ $# == 1 ]]; then
        ref="refs/tags/$1"
        git check-ref-format "$ref" || fail "Tag no válido."
    fi
    for path in git tar python3; do
        command -v "$path" >/dev/null || fail "Falta $path."
    done
    mkdir "$stage" || fail "No se puede reservar $stage para esta instalación."
    trap cleanup EXIT
    trap 'exit 1' HUP INT TERM

    git init -q --bare "$stage/git"
    git -C "$stage/git" fetch -q --depth=1 "$repo" "$ref"
    revision=$(git -C "$stage/git" rev-parse 'FETCH_HEAD^{commit}')
    export_harness "$revision" "$stage/new"
    local package=$stage/new
    for file in technical.md ontology/{example.yaml,metamodel.md,schema.json} scenarios/{example.feature,specification.md}; do
        [[ -s $package/$file ]] || fail "Falta $file."
    done
    for skill in "${skills[@]}"; do
        [[ -s $package/skills/$skill/SKILL.md ]] || fail "Falta la skill $skill."
    done
    "$package/ontology/validate" "$package/ontology/example.yaml"
    "$package/scenarios/validate" "$package/ontology/example.yaml" "$package/scenarios"

    if exists .ontic; then
        [[ ! -L .ontic && -f .ontic/VERSION && ! -L .ontic/VERSION ]] || fail "Conflicto en .ontic."
        previous=$(cat .ontic/VERSION)
        [[ $previous =~ ^[0-9a-f]{40}$ ]] || fail "VERSION desconocida."
        if ! git -C "$stage/git" cat-file -e "$previous^{commit}" 2>/dev/null; then
            git -C "$stage/git" fetch -q --depth=1 "$repo" "$previous"
        fi
        export_harness "$previous" "$stage/original"
        [[ -z $(find .ontic ! -type d ! -type f -print) ]] || fail "Archivo inesperado en .ontic."
        diff -rq "$stage/original" .ontic >/dev/null ||
            fail "La instalación en .ontic contiene cambios locales."
    fi
    for path in .agents .agents/skills; do
        if exists "$path"; then
            [[ -d $path && ! -L $path ]] || fail "Conflicto en $path."
        fi
    done
    for skill in "${skills[@]}"; do
        path=.agents/skills/$skill
        if exists "$path"; then
            [[ -d .ontic && -L $path && $(readlink "$path") == "../../.ontic/skills/$skill" ]] ||
                fail "Ya existe $path."
        fi
    done

    for path in .agents .agents/skills; do
        if [[ ! -d $path ]]; then
            mkdir "$path"
            created_dirs+=("$path")
        fi
    done
    for skill in "${skills[@]}"; do
        path=.agents/skills/$skill
        if ! exists "$path"; then
            ln -s "../../.ontic/skills/$skill" "$path"
            created_links+=("$path")
        fi
    done
    if ! exists technical.md; then
        # Publica una copia independiente sin sobrescribir un archivo existente.
        cp "$package/technical.md" "$stage/technical.md"
        ln "$stage/technical.md" .
        created_technical=true
    fi
    if [[ ${previous:-} != "$revision" || ! -x .ontic/ontology/validate || ! -x .ontic/scenarios/validate ]]; then
        activating=true
        if [[ -d .ontic ]]; then mv .ontic "$stage/previous"; fi
        mv "$package" .ontic
    fi
    finished=true
    echo "Ontic instalado en la revisión $revision."
}

install_ontic "$@"
