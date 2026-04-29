#!/bin/bash

CURDIR=`pwd`

#############################################################################
cd libplist
make install DESTDIR=$CURDIR/dist
cd "$CURDIR"

#############################################################################
cd libimobiledevice-glue
make install DESTDIR=$CURDIR/dist
cd "$CURDIR"

#############################################################################
cd libtatsu
make install DESTDIR=$CURDIR/dist
cd "$CURDIR"

#############################################################################
cd libusbmuxd
make install DESTDIR=$CURDIR/dist
cd "$CURDIR"

#############################################################################
cd libimobiledevice
make install  DESTDIR=$CURDIR/dist
cd "$CURDIR"

#############################################################################
cd libirecovery
make install  DESTDIR=$CURDIR/distt
cd "$CURDIR"

#############################################################################
cd idevicerestore
make install DESTDIR=$CURDIR/dist
cd "$CURDIR"

#############################################################################
cd libideviceactivation
make install DESTDIR=$CURDIR/dist
cd "$CURDIR"

#############################################################################
cd ideviceinstaller
make install  DESTDIR=$CURDIR/dist
cd "$CURDIR"

#############################################################################
# Copy the missing dependency library

cd $CURDIR/dist/$MINGW_PREFIX/bin/
ldd *.exe|grep /mingw64|awk '{print $3}'|grep -v `pwd`|xargs -I {} cp {} .
ldd *.dll|grep /mingw64|awk '{print $3}'|grep -v `pwd`|xargs -I {} cp {} .
cd "$CURDIR"

zip -j libimobiledevice-win64.zip $CURDIR/dist/$MINGW_PREFIX/bin/*

#############################################################################
