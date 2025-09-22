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
function _getNat(_n:go.GoInt):go.Ref<go._internal.math.big.Big_t_nat.T_nat> {
        var _z:go.Ref<go._internal.math.big.Big_t_nat.T_nat> = (null : go.Ref<go._internal.math.big.Big_t_nat.T_nat>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L642"
        {
            var _v = (go._internal.math.big.Big__natpool._natPool.get() : go.AnyInterface);
            if (({
                final value = _v;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                _z = (go.Go.typeAssert(_v, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_t_natdott_nat.__type__godot_internaldotmathdotbigdotBig_t_natdotT_nat })) : go.Ref<go._internal.math.big.Big_t_nat.T_nat>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L645"
        if (({
            final value = _z;
            (value == null || (value : Dynamic).__nil__);
        })) {
            _z = (go.Go.setRef((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_t_natdott_nat.__type__godot_internaldotmathdotbigdotBig_t_natdotT_nat })) : go.Ref<go._internal.math.big.Big_t_nat.T_nat>);
        };
        @:_1 (_z : go._internal.math.big.Big_t_nat.T_nat).__setData__((@:checkr _z ?? throw "null pointer dereference")._make(_n));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L649"
        if ((_n > (0 : go.GoInt) : Bool)) {
            ((_z : go._internal.math.big.Big_t_nat.T_nat))[(0 : go.GoInt)] = (1043915u32 : go._internal.math.big.Big_word.Word);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L652"
        return _z;
    }
