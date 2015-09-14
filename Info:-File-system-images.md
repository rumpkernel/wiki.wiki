Though a rump kernel does not require a root file system image, some
applications and library routines expect to be able to access files.
For example, the `getservent()` call searches `/etc/services`, and
a web server serving static content typically serves it from a file
system hierarchy.  To satisfy these demands, we mount file systems in
the rump kernel file system namespace.  Any file system type, e.g. NFS,
would do, but it's usually simplest mount a prepopulated image.

## [rumprun-packages](http://repo.rumpkernel.org/rumprun-packages)

Rumprun-packages automatically supplies a file system image containing
the necessary config files for every piece of software which requires
them.  See the `stubetc` package for minimal `/etc` contents.
