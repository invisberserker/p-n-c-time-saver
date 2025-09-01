rm -rf dist && mkdir -p dist/

# for file in $(find dev -name "*.js"); do
for file in $(ls dev | grep .js); do
    # Define the output path, replacing 'src/' with 'dist/'
    output_file="dist/${file}"

    # Run terser on the file
    echo "Minifying $file -> $output_file"
    ./node_modules/.bin/terser dev/"$file" --compress --mangle -o "$output_file"
done