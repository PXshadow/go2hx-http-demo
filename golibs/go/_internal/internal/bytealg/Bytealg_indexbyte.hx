package go._internal.internal.bytealg;
function indexByte(_b:go.Slice<go.GoUInt8>, _c:go.GoUInt8):go.GoInt {
        for (i in 0 ... _b.length.toBasic()) {
            if (_b[i] == _c) return i;
        };
        return -1;
    }
