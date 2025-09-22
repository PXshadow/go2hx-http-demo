package go._internal.internal.bytealg;
function indexByteString(_s:go.GoString, _c:go.GoUInt8):go.GoInt {
        for (i in 0 ... _s.length.toBasic()) {
            if (_s[i] == _c) return i;
        };
        return -1;
    }
