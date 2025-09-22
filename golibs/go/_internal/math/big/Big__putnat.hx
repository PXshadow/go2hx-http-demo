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
function _putNat(_x:go.Ref<go._internal.math.big.Big_t_nat.T_nat>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L656"
        go._internal.math.big.Big__natpool._natPool.put(new go.AnyInterface(go.Go.asInterface(_x, _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_t_natdott_nat.__type__godot_internaldotmathdotbigdotBig_t_natdotT_nat), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_t_natdott_nat.__type__godot_internaldotmathdotbigdotBig_t_natdotT_nat }))));
    }
