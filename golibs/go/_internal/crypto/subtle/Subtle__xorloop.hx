package go._internal.crypto.subtle;
import go._internal.unsafe.Unsafe;
private function _xorLoop__tp__0(_dst:go.Slice<go.GoUInt8>, _x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):Void {
        _x = (_x.__slice__(0, (_dst.length)) : go.Slice<go.GoUInt8>);
        _y = (_y.__slice__(0, (_dst.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor_generic.go#L61"
        if (_dst != null) for (_i => _ in _dst) {
            _dst[(_i : go.GoInt)] = (_x[(_i : go.GoInt)] ^ _y[(_i : go.GoInt)] : go.GoUInt8);
        };
    }
overload inline extern function _xorLoop(_dst:go.Slice<go.GoUInt8>, _x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):Void _xorLoop__tp__0(_dst, _x, _y);
private function _xorLoop__tp__1(_dst:go.Slice<go.GoUIntptr>, _x:go.Slice<go.GoUIntptr>, _y:go.Slice<go.GoUIntptr>):Void {
        _x = (_x.__slice__(0, (_dst.length)) : go.Slice<go.GoUIntptr>);
        _y = (_y.__slice__(0, (_dst.length)) : go.Slice<go.GoUIntptr>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor_generic.go#L61"
        if (_dst != null) for (_i => _ in _dst) {
            _dst[(_i : go.GoInt)] = (_x[(_i : go.GoInt)] ^ _y[(_i : go.GoInt)] : go.GoUIntptr);
        };
    }
overload inline extern function _xorLoop(_dst:go.Slice<go.GoUIntptr>, _x:go.Slice<go.GoUIntptr>, _y:go.Slice<go.GoUIntptr>):Void _xorLoop__tp__1(_dst, _x, _y);
