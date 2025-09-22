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
function encryptOAEP(_hash:go._internal.hash.Hash_hash.Hash, _random:go._internal.io.Io_reader.Reader, _pub:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>, _msg:go.Slice<go.GoUInt8>, _label:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L523"
        {
            var _err = (go._internal.crypto.rsa.Rsa__checkpub._checkPub(_pub) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L524"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L526"
        _hash.reset();
        var _k = (_pub.size() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L528"
        if (((_msg.length) > ((_k - ((2 : go.GoInt) * _hash.size() : go.GoInt) : go.GoInt) - (2 : go.GoInt) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L529"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.crypto.rsa.Rsa_errmessagetoolong.errMessageTooLong };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L532"
        if ((false && (({
            final __t__ = _random;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == new go.AnyInterface(go.Go.asInterface((0 : go._internal.crypto.internal.boring.Boring_t_randreader.T_randReader), _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotboringdotboring_t_randreaderdott_randreader.__type__godot_internaldotcryptodotinternaldotboringdotBoring_t_randreaderdotT_randReader), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotboringdotboring_t_randreaderdott_randreader.__type__godot_internaldotcryptodotinternaldotboringdotBoring_t_randreaderdotT_randReader))) : Bool)) {
            var __tmp__ = go._internal.crypto.rsa.Rsa__boringpublickey._boringPublicKey(_pub), _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L534"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L535"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L537"
            return go._internal.crypto.internal.boring.Boring_encryptrsaoaep.encryptRSAOAEP(_hash, _hash, _bkey, _msg, _label);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L539"
        go._internal.crypto.internal.boring.Boring_unreachableexcepttests.unreachableExceptTests();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L541"
        _hash.write(_label);
        var _lHash = _hash.sum((null : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L543"
        _hash.reset();
        var _em = (new go.Slice<go.GoUInt8>((_k : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _seed = (_em.__slice__((1 : go.GoInt), ((1 : go.GoInt) + _hash.size() : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _db = (_em.__slice__(((1 : go.GoInt) + _hash.size() : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L549"
        (_db.__slice__((0 : go.GoInt), _hash.size()) : go.Slice<go.GoUInt8>).__copyTo__(_lHash);
        _db[(((_db.length) - (_msg.length) : go.GoInt) - (1 : go.GoInt) : go.GoInt)] = (1 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L551"
        (_db.__slice__(((_db.length) - (_msg.length) : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(_msg);
        var __tmp__ = go._internal.io.Io_readfull.readFull(_random, _seed), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L554"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L555"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L558"
        go._internal.crypto.rsa.Rsa__mgf1xor._mgf1XOR(_db, _hash, _seed);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L559"
        go._internal.crypto.rsa.Rsa__mgf1xor._mgf1XOR(_seed, _hash, _db);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L561"
        if (false) {
            var _bkey:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA> = (null : go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA>);
            {
                var __tmp__ = go._internal.crypto.rsa.Rsa__boringpublickey._boringPublicKey(_pub);
                _bkey = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L564"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L565"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L567"
            return go._internal.crypto.internal.boring.Boring_encryptrsanopadding.encryptRSANoPadding(_bkey, _em);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L570"
        return go._internal.crypto.rsa.Rsa__encrypt._encrypt(_pub, _em);
    }
