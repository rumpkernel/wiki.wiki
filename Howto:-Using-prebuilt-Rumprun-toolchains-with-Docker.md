## Disclaimer

These are _unofficial_ [Docker](https://www.docker.com/) images provided by me
([[Martin Lucina|People:-Martin-Lucina]]).  They are a work in progress, and
the image names, functionality or "interface" may change.  Send feedback to the
[[mailing list|Info: Community]] or directly to me at https://github.com/mato.

## Available Images

* [mato/rumprun-toolchain-hw-x86_64](https://hub.docker.com/r/mato/rumprun-toolchain-hw-x86_64/): `x86_64` toolchain for the `hw` target
* [mato/rumprun-toolchain-hw-i686](https://hub.docker.com/r/mato/rumprun-toolchain-hw-x86_64/): `i686` toolchain for the `hw` target
* [mato/rumprun-toolchain-xen-x86_64](https://hub.docker.com/r/mato/rumprun-toolchain-hw-x86_64/): `x86_64` toolchain for the `xen` target
* [mato/rumprun-toolchain-xen-i686](https://hub.docker.com/r/mato/rumprun-toolchain-hw-x86_64/): `i686` toolchain for the `xen` target

## Usage

The images should work anywhere Docker does, i.e. on
[Linux](http://docs.docker.com/linux/started/),
[Mac](http://docs.docker.com/mac/started/) or
[Windows](http://docs.docker.com/windows/started/).

To use one of the toolchains, all you need to do is:

    $ docker run -ti mato/rumprun-toolchain-hw-x86_64

This will land you in a non-root shell with the toolchain built and
installed in `$PATH`. The `build` user has full `sudo` rights in the
container in case you wish to install other packages, which you will almost
certainly want to do as the images only contain the minimum needed to clone
and build the toolchain.

## Technical details

The images are fully automated builds, using Dockerfiles from the [mato/rumprun-docker-builds](https://github.com/mato/rumprun-docker-builds) repository.

They are automatically rebuilt and pushed by Docker Hub when all of the
following are true:

1. Changes are committed to the `rumpkernel/rumprun` repository OR the
   `mato/rumprun-docker-builds-repository` OR the official `debian:latest`
   Docker image.
2. The resulting toolchain builds and can successfully compile and bake a
   "Hello, World" program.