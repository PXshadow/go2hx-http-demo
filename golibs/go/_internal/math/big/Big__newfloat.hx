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
function _newFloat(_prec2:go.GoUInt32):go.Ref<go._internal.math.big.Big_float_.Float_> {
        var _z = (go.Go.setRef(({} : go._internal.math.big.Big_float_.Float_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_float_dotfloat_.__type__godot_internaldotmathdotbigdotBig_float_dotFloat_ })) : go.Ref<go._internal.math.big.Big_float_.Float_>);
        (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._make((((_prec2 / (32u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt) * (2 : go.GoInt) : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L129"
        return _z;
    }
