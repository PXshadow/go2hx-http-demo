package go._internal.internal.bytealg;
function count(_b:go.Slice<go.GoUInt8>, _c:go.GoUInt8):go.GoInt {
        var count = 0;
        for (i in 0 ... _b.length.toBasic()) {
            if (_b[i] == _c) count++;
        };
        return count;
    }
