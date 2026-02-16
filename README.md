# HelloXCToolchain

Getting Xcode to build with a custom version of llvm installed via homebrew is not difficult, but a bit finicky.

After installation, you can determine the root of the llvm installation using:

>```LLVM_PATH=$(brew --prefix llvm)```

homebrew's xctoolchain bundle uses relative symlinks to compile binaries.  So if you attempt to copy it to the appropriate location which is:

>```/Library/Developer/Toolchains```

then the symlinks are pointing to non-existent files.

Instead, create a symlink from the llvm xctoolchain bundle (just a directory) to /Library/Developer/Toolchains or ~/Library/Developer/Toolchains

Here's a quickie script:

>```install_llvm_xctoolchain.sh```

NOTE: Apparently you can use the custom clang compiler but you must use the system supplied linker.  Which is I assume why there is no ld binary in the llvm Cellar.

The included Xcode project is hard-wired for LLVM version 21.1.8 - use "Find in files" to find all instances where 21.1.8 is referenced to customize for your use-case.

