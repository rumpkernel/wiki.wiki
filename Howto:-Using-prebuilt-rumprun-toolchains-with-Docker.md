Automated builds of the rumprun toolchain are available as Docker
containers, based on a minimal Debian stable image. They are built using
the Docker Hub automated build facility, and the Dockerfiles can be found
in this repository: https://github.com/mato/rumprun-docker-builds

To use these toolchains, assuming you have Docker installed, all you need
to do is:

    $ docker run -ti mato/rumprun-toolchain-hw-x86_64


This will land you in a non-root shell with the toolchain built and
installed in `$PATH`. The `build` user has full `sudo` rights in the
container in case you wish to install other packages, which you will almost
certainly want to do as the images only contain the minimum needed to clone
and build the toolchain.

You can find the full list of available toolchains at:
https://hub.docker.com/u/mato/

This is a work in progress, the container names may change. I'd appreciate
feedback from folks who know more about Docker in improving these
containers.
