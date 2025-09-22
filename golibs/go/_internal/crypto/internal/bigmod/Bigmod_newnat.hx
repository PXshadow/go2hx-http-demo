package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
function newNat():go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        var _limbs = (new go.Slice<go.GoUInt>((0 : go.GoInt).toBasic(), (64 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L72"
        return (go.Go.setRef((new go._internal.crypto.internal.bigmod.Bigmod_nat.Nat(_limbs) : go._internal.crypto.internal.bigmod.Bigmod_nat.Nat), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotbigmoddotbigmod_natdotnat.__type__godot_internaldotcryptodotinternaldotbigmoddotBigmod_natdotNat })) : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>);
    }
