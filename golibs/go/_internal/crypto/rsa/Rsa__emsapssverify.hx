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
function _emsaPSSVerify(_mHash:go.Slice<go.GoUInt8>, _em:go.Slice<go.GoUInt8>, _emBits:go.GoInt, _sLen:go.GoInt, _hash:go._internal.hash.Hash_hash.Hash):go.Error {
        var _hLen = (_hash.size() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L110"
        if (_sLen == ((-1 : go.GoInt))) {
            _sLen = _hLen;
        };
        var _emLen = (((_emBits + (7 : go.GoInt) : go.GoInt)) / (8 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L114"
        if (_emLen != ((_em.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L115"
            return go._internal.errors.Errors_new_.new_(("rsa: internal error: inconsistent length" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L123"
        if (_hLen != ((_mHash.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L124"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L128"
        if ((_emLen < ((_hLen + _sLen : go.GoInt) + (2 : go.GoInt) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L129"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L134"
        if (_em[(_emLen - (1 : go.GoInt) : go.GoInt)] != ((188 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L135"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        var _db = (_em.__slice__(0, ((_emLen - _hLen : go.GoInt) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _h = (_em.__slice__(((_emLen - _hLen : go.GoInt) - (1 : go.GoInt) : go.GoInt), (_emLen - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _bitMask:go.GoUInt8 = ((255 : go.GoUInt8) >> ((((8 : go.GoInt) * _emLen : go.GoInt) - _emBits : go.GoInt)) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L147"
        if ((_em[(0 : go.GoInt)] & (-1 ^ _bitMask) : go.GoUInt8) != ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L148"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L154"
        go._internal.crypto.rsa.Rsa__mgf1xor._mgf1XOR(_db, _hash, _h);
        _db[(0 : go.GoInt)] = (_db[(0 : go.GoInt)] & (_bitMask) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L161"
        if (_sLen == ((0 : go.GoInt))) {
            var _psLen = (go._internal.bytes.Bytes_indexbyte.indexByte(_db, (1 : go.GoUInt8)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L163"
            if ((_psLen < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L164"
                return go._internal.crypto.rsa.Rsa_errverification.errVerification;
            };
            _sLen = (((_db.length) - _psLen : go.GoInt) - (1 : go.GoInt) : go.GoInt);
        };
        var _psLen = (((_emLen - _hLen : go.GoInt) - _sLen : go.GoInt) - (2 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L174"
        if ((_db.__slice__(0, _psLen) : go.Slice<go.GoUInt8>) != null) for (__0 => _e in (_db.__slice__(0, _psLen) : go.Slice<go.GoUInt8>)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L175"
            if (_e != ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L176"
                return go._internal.crypto.rsa.Rsa_errverification.errVerification;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L179"
        if (_db[(_psLen : go.GoInt)] != ((1 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L180"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        var _salt = (_db.__slice__(((_db.length) - _sLen : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _prefix:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(8, 8).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L193"
        _hash.write((_prefix.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L194"
        _hash.write(_mHash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L195"
        _hash.write(_salt);
        var _h0 = _hash.sum((null : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L200"
        if (!go._internal.bytes.Bytes_equal.equal(_h0, _h)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L201"
            return go._internal.crypto.rsa.Rsa_errverification.errVerification;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pss.go#L203"
        return (null : go.Error);
    }
