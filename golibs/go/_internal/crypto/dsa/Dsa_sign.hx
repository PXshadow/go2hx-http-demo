package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
function sign(_rand:go._internal.io.Io_reader.Reader, _priv:go.Ref<go._internal.crypto.dsa.Dsa_privatekey.PrivateKey>, _hash:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _2 : go.Error; } {
        var _r = (null : go.Ref<go._internal.math.big.Big_int_.Int_>), _s = (null : go.Ref<go._internal.math.big.Big_int_.Int_>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L206"
        go._internal.crypto.internal.randutil.Randutil_maybereadbyte.maybeReadByte(_rand);
        var _n = ((@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.q.bitLen() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L211"
        if (((((((@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.q.sign() <= (0 : go.GoInt) : Bool) || ((@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.p.sign() <= (0 : go.GoInt) : Bool) : Bool) || ((@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.g.sign() <= (0 : go.GoInt) : Bool) : Bool) || ((@:checkr _priv ?? throw "null pointer dereference").x.sign() <= (0 : go.GoInt) : Bool) : Bool) || ((_n % (8 : go.GoInt) : go.GoInt) != (0 : go.GoInt)) : Bool)) {
            _err = go._internal.crypto.dsa.Dsa_errinvalidpublickey.errInvalidPublicKey;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L213"
            return { _0 : _r, _1 : _s, _2 : _err };
        };
        _n = (_n >> ((3i64 : go.GoUInt64)) : go.GoInt);
        var _attempts:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L218"
        {
            _attempts = (10 : go.GoInt);
            while ((_attempts > (0 : go.GoInt) : Bool)) {
                var _k = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
var _buf = (new go.Slice<go.GoUInt8>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L221"
                while (true) {
                    {
                        var __tmp__ = go._internal.io.Io_readfull.readFull(_rand, _buf);
                        _err = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L223"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L224"
                        return { _0 : _r, _1 : _s, _2 : _err };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L226"
                    _k.setBytes(_buf);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L231"
                    if (((_k.sign() > (0 : go.GoInt) : Bool) && (_k.cmp((@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.q) < (0 : go.GoInt) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L232"
                        break;
                    };
                };
var _kInv = go._internal.crypto.dsa.Dsa__fermatinverse._fermatInverse(_k, (@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.q);
_r = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).exp((@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.g, _k, (@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.p);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L239"
                _r.mod(_r, (@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.q);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L241"
                if (_r.sign() == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L242"
                    {
                        _attempts--;
                        continue;
                    };
                };
var _z = _k.setBytes(_hash);
_s = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).mul((@:checkr _priv ?? throw "null pointer dereference").x, _r);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L248"
                _s.add(_s, _z);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L249"
                _s.mod(_s, (@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.q);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L250"
                _s.mul(_s, _kInv);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L251"
                _s.mod(_s, (@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.q);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L253"
                if (_s.sign() != ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L254"
                    break;
                };
                _attempts--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L260"
        if (_attempts == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L261"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _2 : go.Error; } = { _0 : null, _1 : null, _2 : go._internal.crypto.dsa.Dsa_errinvalidpublickey.errInvalidPublicKey };
                _r = __tmp__._0;
                _s = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L264"
        return { _0 : _r, _1 : _s, _2 : _err };
    }
