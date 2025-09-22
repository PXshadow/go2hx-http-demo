package go._internal.crypto.rsa;
import go._internal.errors.Errors;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.crypto.internal.boring.bbig.Bbig;
import go._internal.crypto.internal.bigmod.Bigmod;
import go._internal.math.Math;
import go._internal.crypto.rand.Rand;
function _emsaPSSEncode(_mHash:go.Slice<go.GoUInt8>, _emBits:go.GoInt, _salt:go.Slice<go.GoUInt8>, _hash:go._internal.hash.Hash_hash.Hash):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _hLen = (_hash.size() : go.GoInt);
        var _sLen = (_salt.length : go.GoInt);
        var _emLen = (((_emBits + (7 : go.GoInt) : go.GoInt)) / (8 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L44"
        if ((_mHash.length) != (_hLen)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L45"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_(("crypto/rsa: input must be hashed with given hash" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L50"
        if ((_emLen < ((_hLen + _sLen : go.GoInt) + (2 : go.GoInt) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L51"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errmessagetoolong.errMessageTooLong };
        };
        var _em = (new go.Slice<go.GoUInt8>((_emLen : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _psLen = (((_emLen - _sLen : go.GoInt) - _hLen : go.GoInt) - (2 : go.GoInt) : go.GoInt);
        var _db = (_em.__slice__(0, ((_psLen + (1 : go.GoInt) : go.GoInt) + _sLen : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _h = (_em.__slice__(((_psLen + (1 : go.GoInt) : go.GoInt) + _sLen : go.GoInt), (_emLen - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _prefix:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(8, 8).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L72"
        _hash.write((_prefix.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L73"
        _hash.write(_mHash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L74"
        _hash.write(_salt);
        _h = _hash.sum((_h.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L77"
        _hash.reset();
        _db[(_psLen : go.GoInt)] = (1 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L86"
        (_db.__slice__((_psLen + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_salt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L92"
        go._internal.crypto.rsa.Rsa__mgf1xor._mgf1XOR(_db, _hash, _h);
        _db[(0 : go.GoInt)] = (_db[(0 : go.GoInt)] & (((255 : go.GoUInt8) >> ((((8 : go.GoInt) * _emLen : go.GoInt) - _emBits : go.GoInt)) : go.GoUInt8)) : go.GoUInt8);
        _em[(_emLen - (1 : go.GoInt) : go.GoInt)] = (188 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L103"
        return { _0 : _em, _1 : (null : go.Error) };
    }
