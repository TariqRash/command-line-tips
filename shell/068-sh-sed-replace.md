# sh-sed-replace

```bash
# Print the result
sed 's/old/new/g' file

# Change the file in place (Linux)
sed -i 's/old/new/g' file

# Change the file in place (macOS)
sed -i '' 's/old/new/g' file
```

Replace text on every line. Without `-i` the file is left untouched.
