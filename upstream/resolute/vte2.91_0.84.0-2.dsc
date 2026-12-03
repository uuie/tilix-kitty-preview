-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: vte2.91
Binary: libvte-2.91-0, libvte-2.91-0-udeb, libvte-2.91-gtk4-0, gir1.2-vte-2.91, gir1.2-vte-3.91, libvte-2.91-dev, libvte-2.91-gtk4-dev, libvte-2.91-common, libvte-2.91-doc, libvte-2.91-gtk4-doc
Architecture: any all
Version: 0.84.0-2
Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>
Uploaders: Jeremy Bícha <jbicha@ubuntu.com>
Homepage: https://wiki.gnome.org/Apps/Terminal/VTE
Standards-Version: 4.7.3
Vcs-Browser: https://salsa.debian.org/gnome-team/vte2.91
Vcs-Git: https://salsa.debian.org/gnome-team/vte2.91.git
Testsuite: autopkgtest
Testsuite-Triggers: build-essential
Build-Depends: debhelper-compat (= 13), dh-sequence-gir, dh-sequence-gnome, gettext, gir1.2-cairo-1.0-dev, gir1.2-gdk-3.0-dev, gir1.2-gdk-4.0-dev [amd64 arm64 armhf i386 loong64 ppc64el riscv64 s390x alpha hppa hurd-amd64 hurd-i386 m68k powerpc ppc64 sparc64], gir1.2-graphene-1.0-dev, gir1.2-gsk-4.0-dev [amd64 arm64 armhf i386 loong64 ppc64el riscv64 s390x alpha hppa hurd-amd64 hurd-i386 m68k powerpc ppc64 sparc64], gir1.2-gtk-3.0-dev, gir1.2-gtk-4.0-dev [amd64 arm64 armhf i386 loong64 ppc64el riscv64 s390x alpha hppa hurd-amd64 hurd-i386 m68k powerpc ppc64 sparc64], gir1.2-pango-1.0-dev, gobject-introspection (>= 1.80), libfast-float-dev (>= 6), libglib2.0-dev, libgnutls28-dev, libgtk-3-dev, libgtk-4-dev (>= 4.14) [amd64 arm64 armhf i386 loong64 ppc64el riscv64 s390x alpha hppa hurd-amd64 hurd-i386 m68k powerpc ppc64 sparc64], liblz4-dev, libpango1.0-dev, libpcre2-dev, libsimdutf-dev, libsystemd-dev [linux-any], libxml2-utils, meson, valac
Build-Depends-Indep: gi-docgen <!nodoc>
Package-List:
 gir1.2-vte-2.91 deb introspection optional arch=any
 gir1.2-vte-3.91 deb introspection optional arch=amd64,arm64,armhf,i386,loong64,ppc64el,riscv64,s390x,alpha,hppa,hurd-amd64,hurd-i386,m68k,powerpc,ppc64,sparc64
 libvte-2.91-0 deb libs optional arch=any
 libvte-2.91-0-udeb udeb debian-installer optional arch=any profile=!noudeb profile:v1=!noudeb
 libvte-2.91-common deb libs optional arch=any
 libvte-2.91-dev deb libdevel optional arch=any
 libvte-2.91-doc deb doc optional arch=all profile=!nodoc profile:v1=!nodoc
 libvte-2.91-gtk4-0 deb libs optional arch=amd64,arm64,armhf,i386,loong64,ppc64el,riscv64,s390x,alpha,hppa,hurd-amd64,hurd-i386,m68k,powerpc,ppc64,sparc64
 libvte-2.91-gtk4-dev deb libdevel optional arch=amd64,arm64,armhf,i386,loong64,ppc64el,riscv64,s390x,alpha,hppa,hurd-amd64,hurd-i386,m68k,powerpc,ppc64,sparc64
 libvte-2.91-gtk4-doc deb doc optional arch=all profile=!nodoc profile:v1=!nodoc
Checksums-Sha1:
 13577526044aba21c7e9176a12df2b984c8bffff 1906976 vte2.91_0.84.0.orig.tar.xz
 18952b3dd39c8776e7e562ccea6b841ed4027e88 32604 vte2.91_0.84.0-2.debian.tar.xz
Checksums-Sha256:
 87f008c922b8cdd09a7b758a47248df9bef92243c480182f5331af1119f38cf7 1906976 vte2.91_0.84.0.orig.tar.xz
 ea8655aacad1b9d26ce57509f87fd95f4639e388a40cd39f9773f300dad1e559 32604 vte2.91_0.84.0-2.debian.tar.xz
Files:
 f559ed1dd812013e0326e17a37e72194 1906976 vte2.91_0.84.0.orig.tar.xz
 d6d356ba18ca4259a03fd6cffa401a01 32604 vte2.91_0.84.0-2.debian.tar.xz

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEETQvhLw5HdtiqzpaW5mx3Wuv+bH0FAmnOahsACgkQ5mx3Wuv+
bH08rRAAjf2dbGutzRP9ZcEVN+CvgOjlIw+++aSilTdnguOZtc/AzdZKNIWNCR5O
8DGsvTgy/ljcNhyu9t7ZI0gtHGnqJesI8NyZ096tO7RLSywiVlIDCDQUJqVjesQU
RUNIrf1Oq5aKfnWyveELA9kSYbq1WFxP0Om/QxayNQEnt5LEa4n63vkCrpp2IKr0
3r1D16QqDILT/hqpTIBMoP7k+/2Rg3PWIB2SMrue3NyNoMRQp+a+bTtGHRES1I8N
LYXvopd71oeWPBNi4AKpIyWHg040ZzZjMD4BaqX/St4K9SpvsGWB+hCFWxczgaAq
tuYnilYDt612d9tVs/aPQEzS5hzFvTvrPiFSCikRpdTR66vPH7aoOoppMAw/To0d
5x5RMd9wV/vNUkzIFbaYan0Bf8KcoqzT5Of657uK9FdJwag0pdzi5iZ9yDkjqEHH
OuMeu6jHim93+Kj+ncwDIsB6389BDG8mN+DXeSqo92O/fznAy9YfNZUzH4I2L0Ik
eiqgPjCHrnn2Ez48u3pVYOLc2gIAhkyXiXjhGOPwh0jJ4ndMZaBugb36sQH6P1v2
E1a8HZ/SYMDh/Js4MJEDyYpg45swWJvvfojPx7iyL+F+VxtZ1ZQ2btC4M1bhk40A
bJZo3Vy3ol5paN+1ty5/z1RQQ/fkMQhiXC3/MTqx552N1Ao0GFU=
=qWJO
-----END PGP SIGNATURE-----
