package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function _expandKeyGo(_key:go.Slice<go.GoUInt8>, _enc:go.Slice<go.GoUInt32>, _dec:go.Slice<go.GoUInt32>):Void {
        var _i:go.GoInt = (0 : go.GoInt);
        var _nk = ((_key.length) / (4 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L152"
        {
            _i = (0 : go.GoInt);
            while ((_i < _nk : Bool)) {
                _enc[(_i : go.GoInt)] = go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_key.__slice__(((4 : go.GoInt) * _i : go.GoInt)) : go.Slice<go.GoUInt8>));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L155"
        while ((_i < (_enc.length) : Bool)) {
            var _t = (_enc[(_i - (1 : go.GoInt) : go.GoInt)] : go.GoUInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L157"
            if ((_i % _nk : go.GoInt) == ((0 : go.GoInt))) {
                _t = (go._internal.crypto.aes.Aes__subw._subw(go._internal.crypto.aes.Aes__rotw._rotw(_t)) ^ (((go._internal.crypto.aes.Aes__powx._powx[((_i / _nk : go.GoInt) - (1 : go.GoInt) : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
            } else if (((_nk > (6 : go.GoInt) : Bool) && ((_i % _nk : go.GoInt) == (4 : go.GoInt)) : Bool)) {
                _t = go._internal.crypto.aes.Aes__subw._subw(_t);
            };
_enc[(_i : go.GoInt)] = (_enc[(_i - _nk : go.GoInt)] ^ _t : go.GoUInt32);
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L168"
        if (_dec == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L169"
            return;
        };
        var _n = (_enc.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L172"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                var _ei = ((_n - _i : go.GoInt) - (4 : go.GoInt) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L174"
                {
                    var _j = (0 : go.GoInt);
                    while ((_j < (4 : go.GoInt) : Bool)) {
                        var _x = (_enc[(_ei + _j : go.GoInt)] : go.GoUInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/block.go#L176"
                        if (((_i > (0 : go.GoInt) : Bool) && ((_i + (4 : go.GoInt) : go.GoInt) < _n : Bool) : Bool)) {
                            _x = (((go._internal.crypto.aes.Aes__td0._td0[(go._internal.crypto.aes.Aes__sbox0._sbox0[((_x >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)] : go.GoInt)] ^ go._internal.crypto.aes.Aes__td1._td1[(go._internal.crypto.aes.Aes__sbox0._sbox0[(((_x >> (16i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td2._td2[(go._internal.crypto.aes.Aes__sbox0._sbox0[(((_x >> (8i64 : go.GoUInt64) : go.GoUInt32) & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoInt)] : go.GoUInt32) ^ go._internal.crypto.aes.Aes__td3._td3[(go._internal.crypto.aes.Aes__sbox0._sbox0[((_x & (255u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] : go.GoInt)] : go.GoUInt32);
                        };
_dec[(_i + _j : go.GoInt)] = _x;
                        _j++;
                    };
                };
                _i = (_i + ((4 : go.GoInt)) : go.GoInt);
            };
        };
    }
