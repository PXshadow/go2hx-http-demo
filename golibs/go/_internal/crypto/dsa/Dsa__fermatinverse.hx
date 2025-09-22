package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
function _fermatInverse(_k:go.Ref<go._internal.math.big.Big_int_.Int_>, p:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> {
        var _two = go._internal.math.big.Big_newint.newInt((2i64 : go.GoInt64));
        var _pMinus2 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).sub(p, _two);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L191"
        return (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).exp(_k, _pMinus2, p);
    }
