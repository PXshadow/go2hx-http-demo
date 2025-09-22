package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
function verify(_pub:go.Ref<go._internal.crypto.dsa.Dsa_publickey.PublicKey>, _hash:go.Slice<go.GoUInt8>, _r:go.Ref<go._internal.math.big.Big_int_.Int_>, _s:go.Ref<go._internal.math.big.Big_int_.Int_>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L276"
        if ((@:checkr _pub ?? throw "null pointer dereference").parameters.p.sign() == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L277"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L280"
        if (((_r.sign() < (1 : go.GoInt) : Bool) || (_r.cmp((@:checkr _pub ?? throw "null pointer dereference").parameters.q) >= (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L281"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L283"
        if (((_s.sign() < (1 : go.GoInt) : Bool) || (_s.cmp((@:checkr _pub ?? throw "null pointer dereference").parameters.q) >= (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L284"
            return false;
        };
        var _w = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).modInverse(_s, (@:checkr _pub ?? throw "null pointer dereference").parameters.q);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L288"
        if (({
            final value = _w;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L289"
            return false;
        };
        var _n = ((@:checkr _pub ?? throw "null pointer dereference").parameters.q.bitLen() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L293"
        if ((_n % (8 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L294"
            return false;
        };
        var _z = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).setBytes(_hash);
        var _u1 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).mul(_z, _w);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L299"
        _u1.mod(_u1, (@:checkr _pub ?? throw "null pointer dereference").parameters.q);
        var _u2 = _w.mul(_r, _w);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L301"
        _u2.mod(_u2, (@:checkr _pub ?? throw "null pointer dereference").parameters.q);
        var _v = _u1.exp((@:checkr _pub ?? throw "null pointer dereference").parameters.g, _u1, (@:checkr _pub ?? throw "null pointer dereference").parameters.p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L303"
        _u2.exp((@:checkr _pub ?? throw "null pointer dereference").y, _u2, (@:checkr _pub ?? throw "null pointer dereference").parameters.p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L304"
        _v.mul(_v, _u2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L305"
        _v.mod(_v, (@:checkr _pub ?? throw "null pointer dereference").parameters.p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L306"
        _v.mod(_v, (@:checkr _pub ?? throw "null pointer dereference").parameters.q);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L308"
        return _v.cmp(_r) == ((0 : go.GoInt));
    }
