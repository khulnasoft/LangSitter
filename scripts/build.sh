#!/bin/bash
set -e

# Define the target directory for cloning grammars
GRAMMARS_DIR="../grammars"
mkdir -p "$GRAMMARS_DIR"
cd "$GRAMMARS_DIR"

# List of known Tree-sitter grammar repositories
REPOS=(
  "https://github.com/tree-sitter/tree-sitter-bash.git"
  "https://github.com/tree-sitter/tree-sitter-c.git"
  "https://github.com/tree-sitter/tree-sitter-cpp.git"
  "https://github.com/tree-sitter/tree-sitter-c-sharp.git"
  "https://github.com/tree-sitter/tree-sitter-css.git"
  "https://github.com/tree-sitter/tree-sitter-go.git"
  "https://github.com/tree-sitter/tree-sitter-html.git"
  "https://github.com/tree-sitter/tree-sitter-java.git"
  "https://github.com/tree-sitter/tree-sitter-javascript.git"
  "https://github.com/tree-sitter/tree-sitter-json.git"
  "https://github.com/tree-sitter-grammars/tree-sitter-lua.git"
  "https://github.com/tree-sitter/tree-sitter-python.git"
  "https://github.com/tree-sitter/tree-sitter-ruby.git"
  "https://github.com/tree-sitter/tree-sitter-rust.git"
  "https://github.com/tree-sitter/tree-sitter-typescript.git"
  "https://github.com/tree-sitter-grammars/tree-sitter-php.git"
  "https://github.com/tree-sitter-grammars/tree-sitter-yaml.git"
)

# Clone or update each repository
for repo in "${REPOS[@]}"; do
  repo_name=$(basename "$repo" .git)
  if [ -d "$repo_name" ]; then
    echo "Updating $repo_name..."
    cd "$repo_name" && git pull origin main && cd ..
  else
    echo "Cloning $repo_name..."
    git clone "$repo"
  fi
done

echo "✅ All Tree-sitter grammars have been cloned or updated!"

# Build each grammar if Makefile is present
for dir in "$GRAMMARS_DIR"/*; do
  if [ -f "$dir/Makefile" ]; then
    echo "Building $(basename $dir)..."
    make -C "$dir"
  fi
done

echo "✅ All grammars have been built successfully!"
