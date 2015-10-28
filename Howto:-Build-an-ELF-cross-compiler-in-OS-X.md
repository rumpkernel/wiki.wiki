The built in tools in OSX are not able to build the Rumprun platform, because they generate executables in the Mach-O format. We need to obtain an ELF cross-compiler to that we can build Rumprun.

A simple way to get an ELF cross-compiler for OSX is to build the tools from the NetBSD sources using `build.sh`. Here's how to do that:

```
$ git clone https://github.com/jsonn/src
$ cd src
$ ./build.sh -U -m amd64 tools
```

This should result in a toolchain being available in something like `obj/tooldir.Darwin-15.0.0-x86_64/bin`, which you can add to `$PATH` for the rumprun build.

```
export PATH=$PWD/obj/tooldir.Darwin-15.0.0-x86_64/bin:$PATH
```

You can now tell `build-rr.sh` to use the above compiler and tools by setting the `$CC` variable. 
```
env CC=x86_64--netbsd-gcc ./build-rr.sh (hw|xen}
```

See [[Cross compiling|Howto:-Cross-compiling]]