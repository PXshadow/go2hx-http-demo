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
function newRat(_a:go.GoInt64, _b:go.GoInt64):go.Ref<go._internal.math.big.Big_rat.Rat> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L34"
        return (go.Go.setRef(({} : go._internal.math.big.Big_rat.Rat), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_ratdotrat.__type__godot_internaldotmathdotbigdotBig_ratdotRat })) : go.Ref<go._internal.math.big.Big_rat.Rat>).setFrac64(_a, _b);
    }
