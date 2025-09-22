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
function _decryptPKCS1v15(_priv:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>, _ciphertext:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.GoInt; var _3 : go.Error; } {
        var _valid = (0 : go.GoInt), _em = (null : go.Slice<go.GoUInt8>), _index = (0 : go.GoInt), _err = (null : go.Error);
        var _k = (_priv.size() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L186"
        if ((_k < (11 : go.GoInt) : Bool)) {
            _err = go._internal.crypto.rsa.Rsa_errdecryption.errDecryption;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L188"
            return { _0 : _valid, _1 : _em, _2 : _index, _3 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L191"
        if (false) {
            var _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA> = (null : go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA>);
            {
                var __tmp__ = go._internal.crypto.rsa.Rsa__boringprivatekey._boringPrivateKey(_priv);
                _bkey = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L194"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L195"
                return { _0 : _valid, _1 : _em, _2 : _index, _3 : _err };
            };
            {
                var __tmp__ = go._internal.crypto.internal.boring.Boring_decryptrsanopadding.decryptRSANoPadding(_bkey, _ciphertext);
                _em = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L198"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L199"
                return { _0 : _valid, _1 : _em, _2 : _index, _3 : _err };
            };
        } else {
            {
                var __tmp__ = go._internal.crypto.rsa.Rsa__decrypt._decrypt(_priv, _ciphertext, false);
                _em = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L203"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L204"
                return { _0 : _valid, _1 : _em, _2 : _index, _3 : _err };
            };
        };
        var _firstByteIsZero = (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_em[(0 : go.GoInt)], (0 : go.GoUInt8)) : go.GoInt);
        var _secondByteIsTwo = (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_em[(1 : go.GoInt)], (2 : go.GoUInt8)) : go.GoInt);
        var _lookingForIndex = (1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L217"
        {
            var _i = (2 : go.GoInt);
            while ((_i < (_em.length) : Bool)) {
                var _equals0 = (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_em[(_i : go.GoInt)], (0 : go.GoUInt8)) : go.GoInt);
_index = go._internal.crypto.subtle.Subtle_constanttimeselect.constantTimeSelect((_lookingForIndex & _equals0 : go.GoInt), _i, _index);
_lookingForIndex = go._internal.crypto.subtle.Subtle_constanttimeselect.constantTimeSelect(_equals0, (0 : go.GoInt), _lookingForIndex);
                _i++;
            };
        };
        var _validPS = (go._internal.crypto.subtle.Subtle_constanttimelessoreq.constantTimeLessOrEq((10 : go.GoInt), _index) : go.GoInt);
        _valid = (((_firstByteIsZero & _secondByteIsTwo : go.GoInt) & (((-1 ^ _lookingForIndex) & (1 : go.GoInt) : go.GoInt)) : go.GoInt) & _validPS : go.GoInt);
        _index = go._internal.crypto.subtle.Subtle_constanttimeselect.constantTimeSelect(_valid, (_index + (1 : go.GoInt) : go.GoInt), (0 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/pkcs1v15.go#L229"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.GoInt; var _3 : go.Error; } = { _0 : _valid, _1 : _em, _2 : _index, _3 : (null : go.Error) };
            _valid = __tmp__._0;
            _em = __tmp__._1;
            _index = __tmp__._2;
            _err = __tmp__._3;
            __tmp__;
        };
    }
