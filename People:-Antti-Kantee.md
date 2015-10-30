I work on many things.  The following is a sort of wishfully-thought short-term TODO list.  When an item is edited, it rises to the top, so you can see the approximate stall-factor of items depending on how far down the list they are.

* fix build to support object directories and destdir [Rumprun, rumpctrl]
   + Rumprun now allows destdir for all platforms and 100% objdir builds for hw
   + no immediate plans for rumpctrl
* fix _exit() to deal with threads [Rumprun]
* unify the kernel and application memory pools [Rumprun] \(__progressing__)
   + step 1: introducing the "caller id" to allocators. _done_
   + step 2: unifying the page allocator between platforms. _done_
   + step 3: splitting the page allocator into zones. _not done_
   + step 4: introducing a rump kernel call to deal with external memory backpressure. _not done_ 
   + step 5: defining appropriate limits and introducing necessary heuristics. _not done_
* support fork(), low'ish priority without an immediate use case [Rumprun]
* ARM support [Rumprun] \(__progressing__)
   + step 1: basic support (booting, threading, etc.).  _done_
   + step 2: support for ARM board I/O in Rumprun. _done_
   + step 3: appropriate I/O device components in upstream sources. _not done_
   + step 4: adjust Rumprun for platform/board model instead of just platform. _not done_
* re-abstract sysproxy transport to allow for non-socket implementations [rump kernels]
* fix all bugs [everywhere] \(might take a while)
* create rump kernel mass storage drivers for ATA/IDE devices [Rumprun issue #24]
