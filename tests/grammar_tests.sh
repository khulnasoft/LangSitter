#!/bin/bash
set -e

# Test all grammars
GRAMMARS_DIR="../grammars"
for dir in "$GRAMMARS_DIR"/*; do
  if [ -d "$dir" ]; then
    echo "Testing grammar in $dir..."
    
    # Assuming each grammar has a test command to verify it (this could vary based on the repo)
    if [ -f "$dir/test" ]; then
      # Run the test if a test file is present
      ./test -C "$dir"
    else
      echo "No test file found for $(basename $dir). Skipping."
    fi
  fi
done

echo "✅ Grammar tests completed!"
