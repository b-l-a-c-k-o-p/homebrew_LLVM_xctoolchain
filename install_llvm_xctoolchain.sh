#!/usr/bin/env bash


LLVM_PATH=$(brew --prefix llvm)
TOOLCHAIN_LLVM="$LLVM_PATH/Toolchains"
TOOLCHAIN_DIR="/Library/Developer/Toolchains/"

echo "DESTINATION $TOOLCHAIN_DIR"
ls -al $TOOLCHAIN_DIR
echo "SOURCE $TOOLCHAIN_LLVM"
ls -al $TOOLCHAIN_LLVM

# need logic and syntax to symlink all the items  in $TOOLCHAIN_LLVM folder into /Library/Developer/Toolchains, ie:
# sudo ln -s /opt/homebrew/opt/llvm/Toolchains/LLVM21.1.8.xctoolchain /Library/Developer/Toolchains/LLVM21.1.8.xctoolchain

# Iterate through each item in the LLVM Toolchains folder
for item in "$TOOLCHAIN_LLVM"/*; do
    # Get the base name (e.g., LLVM21.1.8.xctoolchain)
    echo $item
#    read -n 1 -s -r -p "Press any key to continue..."
    
    name=$(basename "$item")
    
    # Construct the destination path
    dest="$TOOLCHAIN_DIR/$name"
    
    if [ -L "$dest" ] || [ -e "$dest" ]; then
        echo "Skipping: $name already exists in destination."
    else
        echo "Linking: $name"
        sudo ln -s "$item" "$dest"
    fi
done

echo "DESTINATION $TOOLCHAIN_DIR"
ls -al $TOOLCHAIN_DIR
