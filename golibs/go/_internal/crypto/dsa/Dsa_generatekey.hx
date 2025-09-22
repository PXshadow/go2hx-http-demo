package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
function generateKey(_priv:go.Ref<go._internal.crypto.dsa.Dsa_privatekey.PrivateKey>, _rand:go._internal.io.Io_reader.Reader):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L160"
        if (((({
            final value = (@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.p;
            (value == null || (value : Dynamic).__nil__);
        }) || ({
            final value = (@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.q;
            (value == null || (value : Dynamic).__nil__);
        }) : Bool) || ({
            final value = (@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.g;
            (value == null || (value : Dynamic).__nil__);
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L161"
            return go._internal.errors.Errors_new_.new_(("crypto/dsa: parameters not set up before generating key" : go.GoString));
        };
        var _x = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _xBytes = (new go.Slice<go.GoUInt8>(((@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.q.bitLen() / (8 : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L167"
        while (true) {
            var __tmp__ = go._internal.io.Io_readfull.readFull(_rand, _xBytes), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L169"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L170"
                return _err;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L172"
            _x.setBytes(_xBytes);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L173"
            if (((_x.sign() != (0 : go.GoInt)) && (_x.cmp((@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.q) < (0 : go.GoInt) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L174"
                break;
            };
        };
        (@:checkr _priv ?? throw "null pointer dereference").x = _x;
        (@:checkr _priv ?? throw "null pointer dereference").publicKey.y = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L180"
        (@:checkr _priv ?? throw "null pointer dereference").publicKey.y.exp((@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.g, _x, (@:checkr _priv ?? throw "null pointer dereference").publicKey.parameters.p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L181"
        return (null : go.Error);
    }
