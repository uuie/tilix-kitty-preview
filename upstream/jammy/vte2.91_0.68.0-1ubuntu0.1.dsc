-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Format: 3.0 (quilt)
Source: vte2.91
Binary: libvte-2.91-0, libvte-2.91-0-udeb, gir1.2-vte-2.91, libvte-2.91-dev, libvte-2.91-common, libvte-2.91-doc
Architecture: any all
Version: 0.68.0-1ubuntu0.1
Maintainer: Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Uploaders: Gunnar Hjalmarsson <gunnarhj@debian.org>, Iain Lane <laney@debian.org>, Jeremy Bicha <jbicha@ubuntu.com>, Laurent Bigonville <bigon@debian.org>
Homepage: https://wiki.gnome.org/Apps/Terminal/VTE
Standards-Version: 4.6.0
Vcs-Browser: https://salsa.debian.org/gnome-team/vte2.91
Vcs-Git: https://salsa.debian.org/gnome-team/vte2.91.git
Testsuite: autopkgtest
Testsuite-Triggers: build-essential
Build-Depends: debhelper-compat (= 13), dh-sequence-gnome, dh-sequence-gir, gettext, gtk-doc-tools, libgirepository1.0-dev (>= 0.9.12), libglib2.0-dev (>= 2.52.0), libgnutls28-dev (>= 3.2.7), libgtk-3-dev (>= 3.24.22), libpango1.0-dev (>= 1.22.0), libpcre2-dev (>= 10.21), libsystemd-dev (>= 220) [linux-any], libxml2-utils, meson (>= 0.50.0), valac (>= 0.31.1)
Build-Depends-Indep: libatk1.0-doc <!nodoc>, libglib2.0-doc <!nodoc>, libgtk-3-doc <!nodoc>
Package-List:
 gir1.2-vte-2.91 deb introspection optional arch=any
 libvte-2.91-0 deb libs optional arch=any
 libvte-2.91-0-udeb udeb debian-installer optional arch=any profile=!noudeb
 libvte-2.91-common deb libs optional arch=any
 libvte-2.91-dev deb libdevel optional arch=any
 libvte-2.91-doc deb doc optional arch=all profile=!nodoc
Checksums-Sha1:
 89a5a0b9edb49257dd73ff3ae85a8226221856d9 901856 vte2.91_0.68.0.orig.tar.xz
 58f2be2bf5319e3ba4c3f35d9bf3762c2862bfb1 25308 vte2.91_0.68.0-1ubuntu0.1.debian.tar.xz
Checksums-Sha256:
 13e7d4789ca216a33780030d246c9b13ddbfd04094c6316eea7ff92284dd1749 901856 vte2.91_0.68.0.orig.tar.xz
 58916f47055901cfbe58f2304bdd93a2db1ef4d56ff2e329fad1987b2f2ca542 25308 vte2.91_0.68.0-1ubuntu0.1.debian.tar.xz
Files:
 895a99ff50461fa65717112afbf56e8d 901856 vte2.91_0.68.0.orig.tar.xz
 87c142254f8ad00d52c5b51924e5ef98 25308 vte2.91_0.68.0-1ubuntu0.1.debian.tar.xz
Original-Maintainer: Debian GNOME Maintainers <pkg-gnome-maintainers@lists.alioth.debian.org>

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEUMSg3c8x5FLOsZtRZWnYVadEvpMFAmZptjIACgkQZWnYVadE
vpPYphAAmuPTgDadwW9/ybDylN0pfQSOjxr3gImGz9Dgu14vtsVd3LcW9ON3sG/b
f6ZqrVC9nBymx5ZU9xnhXSMWi0vz/AYZMBGitcQHCMLvjqX0LY0I68svRV9HU99C
7AsLLRYUrPfMIcHSMwM9qaJs8yVUq1QKIKTfCZNNnbTJ1B0aEc58roQQ99VmI9i2
n+xfvS/KcBeqWzI5pgblrGoB8QoVwR7cP7+UOfIqtq5hNMtWze1hKepSc0xlpRVB
yCPBxYne/1VPOiDLU21tjVpY1ur9wPAgJ4RIWcZUpPKYhiEqHMtSTAKyEtbPT5mh
IYdM15+3i7qE1al/RBTzed5g5LtsMpblEqC5EanSF0TjNyzrzoXm51ENlGHiNgUL
NIjkSwBmJGbYvk7pvEziTEY4OCUvD2HDM3pW76GYjk9hFYcfFabn+p2FfwMuSLvp
cq/nb6oCmF13cGlPsfR/Tsvr/Tl4Ko/5xYeKlAUJLzYbRkeUMzFc/AyU0N2qyVnj
Nh9rUsAnDYLJP3CzUwBgVvcQDIoAhwl1V4BhdtNxZOINnX3+AC+cyufTlXu2/N/5
1NRPoSLrY9i3P09jQVPD/fZMI9Kk/cRoGw0rn1wfZjhUbbEqXJYyDCAFQP5ynZMw
xrBKyGIBZAIU56aH9Gh3uCtnqMFlFXstzpQBAOklnoQz5JDdOwc=
=xjAI
-----END PGP SIGNATURE-----
