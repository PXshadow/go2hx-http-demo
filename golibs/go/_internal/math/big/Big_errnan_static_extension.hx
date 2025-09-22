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
@:keep @:allow(go._internal.math.big.Big.ErrNaN_asInterface) class ErrNaN_static_extension {
    @:keep
    @:tdfield
    static public function error( _err:go._internal.math.big.Big_errnan.ErrNaN):go.GoString {
        @:recv var _err:go._internal.math.big.Big_errnan.ErrNaN = _err?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L82"
        return _err._msg?.__copy__();
    }
}
