_This page details the extra steps required to obtain a Rumprun toolchain in OS X. For a complete tutorial on building a Rumprun Unikernel please see [[Rumprun unikernel tutorial|Tutorial:-Building-Rumprun-Unikernels]] and return here when directed._

# Overview

The built in tools in OS X are not able to build the Rumprun platform, because they generate executables in the Mach-O format. So to obtain a Rumprun toolchain in OS X we have 2 options:

- Use a [[prebuilt toolchain|Howto:-Using-prebuilt-Rumprun-toolchains-with-Docker]] in Docker.
- Build a compatible compiler in OS X and then build Rumprun using that compiler.

The rest of this page details option 2.

## Build an ELF cross-compiler

A simple way to get an ELF cross-compiler for OS X is to build the tools from the NetBSD sources using `build.sh`:

```
$ mkdir netbsd
$ cd netbsd
$ curl -OOOO http://ftp.netbsd.org/pub/NetBSD/NetBSD-7.0/source/sets/{share,gnu,sys,}src.tgz
$ for file in *.tgz; do tar -xzf $file; done
$ cd usr/src
$ ./build.sh -U -T elftools.x86_64 -m amd64 tools
[... much compiling ...]
```

This should result in a toolchain being available in `elftools.x86_64/bin`.

## Build Rumprun

Add the toolchain you built above to your `$PATH`. While we're here we'll also set the location of the `readelf` command, as we'll need that later:

```
$ export PATH=$PWD/elftools.x86_64/bin:$PATH
$ export READELF=$PWD/elftools.x86_64/bin/x86_64--netbsd-readelf
```

You can now tell `build-rr.sh` to use the above compiler and tools by setting the `$CC` variable.

```
$ env CC=x86_64--netbsd-gcc ./build-rr.sh hw
```

At this point you should be able to eg. continue the [[Rumprun unikernel tutorial|Tutorial:-Building-Rumprun-Unikernels]] as per the instructions. You'll need to set the `$READELF` variable to use `rumprun` or `rumprun-bake`.