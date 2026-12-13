#!/usr/bin/env python3
"""Replace assets/main.gdc inside an exported Godot APK and bump versionName.

usage: patch_apk.py BASE.apk NEW_MAIN.GDC OUT.apk [VERSION e.g. 0.20.18]

versionName is patched in place inside AndroidManifest.xml. The new value must be the
same byte length as the old one (both UTF-16), which "0.20.17" -> "0.20.18" satisfies.
"""
import sys, zipfile, struct

def main():
    if len(sys.argv) < 4:
        sys.exit(__doc__)
    base, gdc, out = sys.argv[1:4]
    ver = sys.argv[4] if len(sys.argv) > 4 else None
    new = open(gdc, 'rb').read()
    zin = zipfile.ZipFile(base)
    zout = zipfile.ZipFile(out, 'w')
    old_ver = None
    for it in zin.infolist():
        data = zin.read(it.filename)
        if it.filename == 'assets/main.gdc':
            data = new
        elif it.filename == 'AndroidManifest.xml' and ver:
            b = bytearray(data)
            i = b.find('0.20.'.encode('utf-16-le'))
            if i > 0:
                old = bytes(b[i:i + len(ver) * 2]).decode('utf-16-le')
                old_ver = old
                if len(old) != len(ver):
                    sys.exit('versionName length mismatch: %r vs %r' % (old, ver))
                b[i:i + len(ver) * 2] = ver.encode('utf-16-le')
            data = bytes(b)
        zi = zipfile.ZipInfo(it.filename, date_time=it.date_time)
        zi.compress_type = it.compress_type
        zi.external_attr = it.external_attr
        zout.writestr(zi, data)
    zout.close(); zin.close()
    print('wrote %s (versionName %s -> %s, main.gdc %d bytes)' % (out, old_ver, ver, len(new)))

if __name__ == '__main__':
    main()
