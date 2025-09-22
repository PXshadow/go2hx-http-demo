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
function parseFloat(_s:go.GoString, _base:go.GoInt, _prec:go.GoUInt, _mode:go._internal.math.big.Big_roundingmode.RoundingMode):{ var _0 : go.Ref<go._internal.math.big.Big_float_.Float_>; var _1 : go.GoInt; var _2 : go.Error; } {
        var _f = (null : go.Ref<go._internal.math.big.Big_float_.Float_>), _b = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L288"
        return (go.Go.setRef(({} : go._internal.math.big.Big_float_.Float_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_float_dotfloat_.__type__godot_internaldotmathdotbigdotBig_float_dotFloat_ })) : go.Ref<go._internal.math.big.Big_float_.Float_>).setPrec(_prec).setMode(_mode).parse(_s?.__copy__(), _base);
    }
