This page contains links to various publications and talks on the rump kernel ecosystem.  Note that each entry represents the understandings of the respective author(s) at the time.

The page is divided into following subsections:

* [[Articles|Info:-Publications-and-talks#articles-and-publications]].  If the article was presented, link to video/slides may be included.  All entries in this subsection _must_ have a `[paper]` link.
* [[Talks|Info:-Publications-and-talks#talks]], with links to either the video or slides.  Conference presentations without an accompanying paper go into this subsection.
* [[Theses|Info:-Publications-and-talks#theses]], academic theses featuring rump kernels in some capacity.
* [[Blog posts|Info:-Publications-and-talks#blog-posts]].

When adding new entries, try to remain consistent with the existing entries in the relevant
subsection.  A date (Year or Month+Year) is required for all entries.  Use reverse chronological sort within subsections.

Articles and publications
-------------------------

- __The rump kernel: A tool for driver development and a toolkit for applications__ [paper/video upcoming, [slides](http://asiabsdcon2015.myriabit.eu/)]
  +  _Justin Cormack_
  + AsiaBSDCon 2015
  + see title for summary ;-)
  + fun fact: slides are hosted on a Rumprun stack running on Xen
- __Rump Kernels: No OS? No Problem!__ [[paper](https://www.usenix.org/publications/login/october-2014-vol-39-no-5/rump-kernels-no-os-no-problem)]
  +  _Antti Kantee, Justin Cormack_
  + USENIX ;login:, October 2014
  + summary of rump kernels, especially from the perspective of Rumprun.
- __Rump Device Drivers: Shine On You Kernel Diamond__ [[paper](http://ftp.NetBSD.org/pub/NetBSD/misc/pooka/tmp/rumpdev.pdf), [video](http://www.youtube.com/watch?v=3AJNxa33pzk)]
  + _Antti Kantee_
  + AsiaBSDCon 2010
  +  describes device drivers and USB
- __Ultralight Kernel Virtualization with Runnable Userspace Meta Programs__ [[paper](http://www.cs.hut.fi/~pooka/pubs/rumpkernel-2009.pdf), UNPUBLISHED] <a name=user-content-paper-2009></a>
  + _Antti Kantee_
  + October 2009 manuscript, submitted to EuroSys'10 (rejected).  Earlier double-blind revision submitted to SOSP'09 (rejected).  Partially rewritten version submitted to OSDI'10 (rejected).  Parts were used in http://www.fixup.fi/misc/rumpkernel-book/
  + Most of the core ideas of rump kernels had been figured out.  Terminology was still wavering.  Also, it was not completely clear at this point what are the good choices for making existing applications use rump kernels.
- __Fs-utils: File Systems Access Tools for Userland__ [[paper](http://www.ukuug.org/events/eurobsdcon2009/papers/ebc09_fs-utils.pdf)]
  + _Arnaud Ysmal, Antti Kantee_
  + EuroBSDCon 2009
  + fs-utils, an mtools-like utility kit which uses rump kernel file systems as a backend
- __Rump File Systems: Kernel Code Reborn__ [[paper](http://usenix.org/events/usenix09/tech/full_papers/kantee/kantee.pdf), [slides](http://usenix.org/events/usenix09/tech/slides/kantee.pdf)]
  + _Antti Kantee_
  + 2009 USENIX Annual Technical Conference
  + kernel file system code and its uses in userspace
- __Kernel Development in Userspace - The Rump Approach__ [[paper](http://www.bsdcan.org/2009/schedule/attachments/104_rumpdevel.pdf), [slides](http://www.bsdcan.org/2009/schedule/attachments/105_bsdcan09-kantee.pdf)]
  + _Antti Kantee_
  + BSDCan 2009
  + kernel development with rump kernels
- __Environmental Independence: BSD Kernel TCP/IP in Userspace__ [[paper](http://2009.asiabsdcon.org/papers/abc2009-P5A-paper.pdf), [video](http://www.youtube.com/watch?v=RxFctq8A0WI)]
  + _Antti Kantee_
  + AsiaBSDCon 2009
  + networking with rump kernels
- __Systems for the Real World__ [[paper](http://www.cs.hut.fi/~pooka/pubs/rumpkernel-positionpaper-2007.pdf), UNPUBLISHED] <a name=user-content-positionpaper-2007></a>
  + _Antti Kantee_
  + December 2007 short position paper / research statement
  + Another one for the "historical interest" bin, not all concepts and terms have crispened up yet.  The thing to note is the attitude towards architecture.  Some of the currently popular use cases for rump kernels, such as the Rumprun unikernel, were not goals back then, but later were trivial to realize due to the attention to architecture.
- __Kernel File Systems as Userspace Programs__ [[paper](http://www.cs.hut.fi/~pooka/pubs/rumpkernel-2007.pdf), UNPUBLISHED] <a name=user-content-paper-2007></a>
  + _Antti Kantee_
  + September 2007 manuscript, submitted to EuroSys'08 (rejected).  Later revisions submitted to USENIX ATC'08, FAST'09 and EuroSys'09 (rejected).  Accepted to USENIX ATC'09.
  + Mostly for historical curiosity, linked version was written three months after work on rump kernels started.  Compare to the USENIX one linked above to see how things developed.

Talks
-----

- __The Rumprun Unikernel__ [[slides](https://gandro.github.io/public/pkgsrcCon16/rumprun.pdf)]
  + _Sebastian Wicki_
  + pkgsrcCon 2016
  + Introduction to the Rumprun unikernel
- __Running go on RumpRun or famous computer scientists you should know__ [[slides](https://speakerdeck.com/eyberg/running-go-on-rumprun)]
  + _Ian Eyberg_
  + SCALE 14X
- __TCP/IP Offload to Minion Cores using Rump Kernels__ [[video](https://www.youtube.com/watch?v=Gt02N5ualXo), [slides](https://gandro.github.io/public/orconf/minionrump.pdf)]
  + _Sebastian Wicki_
  + ORConf 2015
  + general introduction to rump kernels and their use in a Summer of Code project
- __Deploying Real-World Software Today as Unikernels on Xen with Rumprun__ [[video](https://www.youtube.com/watch?v=2v-ItlQ324I), [slides](https://lucina.net/files/rumprun-xpds2015.pdf)]
  + _Martin Lucina_
  + Xen Project Developer Summit, 2015
  + demonstrates deploying a full RAMP stack (Nginx, MySQL, PHP) with Rumprun on Xen
- __Development of vxlan(4) using rump kernel__ [video upcoming, [slides](http://www.netbsd.org/gallery/presentations/goda/2015_AsiaBSDCon/development_of_vxlan_using_rumpkernel.pdf)]
  + _Kazuya GODA_
  + AsiaBSDCon 2015 NetBSD BoF
  + step-by-step howto of developing the vxlan driver for NetBSD
- __Rumprun for Rump Kernels: Instant Unikernels for POSIX applications__ [[slides](http://operatingsystems.io/slides/rumprun-rump-kernels-lucina.pdf)]
  + _Martin Lucina_
  + New Directions in Operating Systems, 2014
  + demonstrates the `rumprun` tool for deploying Rump Kernels as Unikernels on Xen
- __Rump kernels and {why,how} we got here__ [[video](https://www.youtube.com/watch?v=GoB73cVyScI), [slides](http://operatingsystems.io/slides/rumpkernel.pdf)]
  + _Antti Kantee_
  + overview and history
  + New Directions in Operating Systems, 2014
- __Running Applications on the NetBSD Rump Kernel__ [[video](https://va.ludost.net/files/eurobsdcon/2014/Pirin/03.Saturday/02.Running%20Applications%20on%20the%20NetBSD%20Rump%20Kernel%20-%20Justin%20Cormack.mp4), [slides](http://eurobsdcon.myriabit.eu/)]
  + _Justin Cormack_
  + new developments and running applications
  + EuroBSDCon 2014
- __Rump Kernels, Just Components__ [[video](http://video.fosdem.org/2014/H2214/Sunday/Rump_Kernels_Just_Components.webm), [slides](https://fosdem.org/2014/schedule/event/01_uk_rump_kernels/attachments/slides/398/export/events/attachments/01_uk_rump_kernels/slides/398/fosdem2014.pdf)]
  + _Antti Kantee_
  + rump kernels as reusable and platform-agnostic drivers; targets a developer audience
  + FOSDEM 2014 Microkernel devroom
- __The Anykernel and Rump Kernels__ [[video](http://video.fosdem.org/2013/maintracks/K.1.105/The_Anykernel_and_Rump_Kernels.webm), [slides](https://fosdem.org/2013/schedule/event/operating_systems_anykernel/attachments/slides/244/export/events/attachments/operating_systems_anykernel/slides/244/fosdem2013_rumpkern.pdf), [interview](https://archive.fosdem.org/2013/interviews/2013-antii-kantee/)]
  + _Antti Kantee_
  + FOSDEM 2013 Operating Systems track
  + general overview, demonstrates rump kernels running on Windows and in Firefox
- __Ultralightweight Kernel Service Virtualization with Rump Kernels__ [[slides](https://github.com/rumpkernel/wiki/raw/master/talks/fosdem2012.pdf)] <a name=user-content-fosdem-2012></a>
  + _Antti Kantee_
  + FOSDEM 2012 Virtualization and Cloud Devroom
  + motivation, general overview, use cases
  
Theses
------
- __User space approach to audio device driving on UNIX-like systems__ [[pdf](http://upcommons.upc.edu/pfc/bitstream/2099.1/25316/1/104462.pdf)]
  + _Robert Millan_
  + Universitat Politècnica de Catalunya, 2015
- __A Split TCP/IP Stack Implementation for GNU/Linux__ [[pdf](http://os.inf.tu-dresden.de/papers_ps/unzner-diplom.pdf)]
  + _Martin Unzner_
  + TU Dresden, 2014
- __The Design and Implementation of the Anykernel and Rump Kernels__ [[pdf](http://lib.tkk.fi/Diss/2012/isbn9789526049175/isbn9789526049175.pdf)]
  + _Antti Kantee_
  + Aalto University, 2012.

Blog posts
----------

-   [On rump kernels and the Rumprun unikernel](https://blog.xenproject.org/2015/08/06/on-rump-kernels-and-the-rumprun-unikernel/) (Xen Project blog, 2015)
-   [An Internet-Ready OS From Scratch in a Week — Rump Kernels on Bare
    Metal](http://blog.netbsd.org/tnf/entry/an_internet_ready_os_from) (NetBSD blog, 2014)
-   [Running rump kernels and applications on Xen without a full
    OS](http://blog.NetBSD.org/tnf/entry/running_applications_on_the_xen) (NetBSD blog, 2013)
-   [PCI device driver support in rump kernels on
    Xen](http://blog.NetBSD.org/tnf/entry/pci_driver_support_for_rump) (NetBSD blog, 2013)
-   [Experiment with a rump kernel hypervisor for the Linux
    kernel](http://blog.NetBSD.org/tnf/entry/a_rump_kernel_hypervisor_for)
    which allows rump kernels to run *in* the Linux kernel (NetBSD blog, 2013)
-   [Experiment on compiling rump kernels to javascript and running them
    in the
    browser](http://blog.NetBSD.org/tnf/entry/kernel_drivers_compiled_to_javascript) (NetBSD blog, 2012)
-   [Kernel Servers using
    Rump [Kernels]](http://www.NetBSD.org/docs/rump/sysproxy.html) (NetBSD website, 2011)
-   [Tutorial On Rump Kernel Servers and
    Clients](http://www.NetBSD.org/docs/rump/sptut.html) (NetBSD website, 2011)
-   [Revolutionizing Kernel Development: Testing With
    Rump [Kernels]](http://blog.NetBSD.org/tnf/entry/revolutionizing_kernel_development_testing_with) (NetBSD blog, 2010)
