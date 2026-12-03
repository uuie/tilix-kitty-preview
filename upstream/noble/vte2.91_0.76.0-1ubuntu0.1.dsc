-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: vte2.91
Binary: libvte-2.91-0, libvte-2.91-0-udeb, libvte-2.91-gtk4-0, gir1.2-vte-2.91, gir1.2-vte-3.91, libvte-2.91-dev, libvte-2.91-gtk4-dev, libvte-2.91-common, libvte-2.91-doc, libvte-2.91-gtk4-doc
Architecture: any all
Version: 0.76.0-1ubuntu0.1
Maintainer: Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Uploaders: Jeremy Bícha <jbicha@ubuntu.com>
Homepage: https://wiki.gnome.org/Apps/Terminal/VTE
Standards-Version: 4.6.2
Vcs-Browser: https://salsa.debian.org/gnome-team/vte2.91
Vcs-Git: https://salsa.debian.org/gnome-team/vte2.91.git
Testsuite: autopkgtest
Testsuite-Triggers: build-essential
Build-Depends: debhelper-compat (= 13), dh-sequence-gnome, dh-sequence-gir, gettext, gi-docgen, libgirepository1.0-dev (>= 0.9.12), libglib2.0-dev (>= 2.72.0), libgnutls28-dev (>= 3.2.7), libgtk-3-dev (>= 3.24.22), libgtk-4-dev (>= 4.14), liblz4-dev, libpango1.0-dev (>= 1.22.0), libpcre2-dev (>= 10.21), libsystemd-dev (>= 220) [linux-any], libxml2-utils, meson (>= 0.50.0), valac (>= 0.31.1)
Build-Depends-Indep: libatk1.0-doc <!nodoc>, libglib2.0-doc <!nodoc>, libgtk-3-doc <!nodoc>
Package-List:
 gir1.2-vte-2.91 deb introspection optional arch=any
 gir1.2-vte-3.91 deb introspection optional arch=any
 libvte-2.91-0 deb libs optional arch=any
 libvte-2.91-0-udeb udeb debian-installer optional arch=any profile=!noudeb
 libvte-2.91-common deb libs optional arch=any
 libvte-2.91-dev deb libdevel optional arch=any
 libvte-2.91-doc deb doc optional arch=all profile=!nodoc
 libvte-2.91-gtk4-0 deb libs optional arch=any
 libvte-2.91-gtk4-dev deb libdevel optional arch=any
 libvte-2.91-gtk4-doc deb doc optional arch=all profile=!nodoc
Checksums-Sha1:
 9ca7a7aa82a56ee77e5ce93722ba24248a66e7de 956648 vte2.91_0.76.0.orig.tar.xz
 33d1a48b66a3a171662caddeb90e9b9a98c11dca 27164 vte2.91_0.76.0-1ubuntu0.1.debian.tar.xz
Checksums-Sha256:
 bbce30b8f504370b12d6439c07a82993e97d7e9afe2dd367817cd58ff029ffda 956648 vte2.91_0.76.0.orig.tar.xz
 d2650d47324c13da8bc48f3b0e9c77ccc1e66d6043f3fae4a708a4d1a07f28c5 27164 vte2.91_0.76.0-1ubuntu0.1.debian.tar.xz
Files:
 7b0d0d04bc311f707c03cb1a406a68ee 956648 vte2.91_0.76.0.orig.tar.xz
 b08ce8c4626bcbc25b6867c9461502a6 27164 vte2.91_0.76.0-1ubuntu0.1.debian.tar.xz
Original-Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEUMSg3c8x5FLOsZtRZWnYVadEvpMFAmZptkoACgkQZWnYVadE
vpOlkA//Rr0gguNg4G3dLu1hsUjD+ozMO6IBZrCgtuz4PZ2eoK9UVE+/OzAOaokh
7VPBL7iZhHdCgw2FmXSKDqbeGNVKkyiWyGx1T8FrM+1pOc/sL1NLEfc/MkJOT4Zt
FxqavNJW2jFfjdRFbFLD61idQLwfuLdZpvxyAmrEDDDFVfB/gCxnDcgUo865DbRN
J2NwGZpuXK/KRoAMnQVNZ6zxIePOSbMplFB89EmfY1f5BLCnWxx9CxdQpQZy/ryw
sz7XOEoD9dWaVxqErh2aNfJqN/t8bCg2zCAZePIeKziTXowzgCTJMhjvrfC0hnyn
oVr7Z71biQn/rkdKvzYpn/Ug7M+/CZ1/MHOxUiltFRdKuyS6xOd5W8ll5cE1PYab
cODHePqHmfLBL05LEAcuzNsPMVzj5TPS3DXg3UYIbtap+gTag+GUOBEA8zSm8Ahq
qaZ9LrQ+81A+7QFUJyA2p6Kt2MZIVqQmweQ+4aSyTiYp8jf9MMq5tyfVIuHFWPHe
DEe6Dc+IXQUVhh82kUvzFPQabqOe1lw9KOgTbcJiTrB9SPp124nXHMwVfekuQQBl
guEXP8+MEvHlPW6dY1HdGUn7E8RGlLR6ghraGS/2pdHN4kuF5cLN0fATOGF75C6T
B+c/qQ/wA1Gm3Rqcv9fvGvg/Ax/PTsCuozk03/gnml0+tmIgt3I=
=ls5b
-----END PGP SIGNATURE-----
