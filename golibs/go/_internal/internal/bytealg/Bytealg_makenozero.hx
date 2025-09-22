package go._internal.internal.bytealg;
function makeNoZero(_n:go.GoInt):go.Slice<go.GoUInt8> {
        final s = new go.Slice<go.GoByte>(_n, _n).__setNumber32__();
        return s;
    }
