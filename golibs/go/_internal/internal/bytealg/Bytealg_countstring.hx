package go._internal.internal.bytealg;
function countString(_s:go.GoString, _c:go.GoUInt8):go.GoInt {
        var count = 0;
        for (i in 0 ... _s.length.toBasic()) {
            if (_s[i] == _c) count++;
        };
        return count;
    }
