## Disclaimer

These are _unofficial_ [Docker](https://www.docker.com/) images provided by me
([[Martin Lucina|People:-Martin-Lucina]]).  They are a work in progress, and
the image names may change.  I'd appreciate feedback from folks who know more
about Docker in improving these containers, please send it to the
[[mailing list|Info: Community]] or directly to me at <mato@rumpkernel.org>.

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

You can find the full list of available toolchains at:
https://hub.docker.com/u/mato/

## Technical details

The images are fully automated builds, using the Dockerfiles in my Github
repository: https://github.com/mato/rumprun-docker-builds

They are automatically rebuilt and pushed by Docker Hub when all of the
following are true:

1. Changes are committed to the `rumpkernel/rumprun` repository OR the
   `mato/rumprun-docker-builds-repository` OR the official `debian:latest`
   Docker image.
2. The resulting toolchain builds and can successfully compile and bake a
   "Hello, World" program.

This will be improved in future to run the same tests as the regular Travis CI
build for rumprun.
