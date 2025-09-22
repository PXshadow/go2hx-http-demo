package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
function newFloat(_x:go.GoFloat64):go.Ref<go._internal.math.big.Big_float_.Float_> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L89"
        if (go._internal.math.Math_isnan.isNaN(_x)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L90"
            throw new go.AnyInterface(go.Go.asInterface((new go._internal.math.big.Big_errnan.ErrNaN(("NewFloat(NaN)" : go.GoString)) : go._internal.math.big.Big_errnan.ErrNaN), _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L92"
        return (go.Go.setRef(({} : go._internal.math.big.Big_float_.Float_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_float_dotfloat_.__type__godot_internaldotmathdotbigdotBig_float_dotFloat_ })) : go.Ref<go._internal.math.big.Big_float_.Float_>).setFloat64(_x);
    }
