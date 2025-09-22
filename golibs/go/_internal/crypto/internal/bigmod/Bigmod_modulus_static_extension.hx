package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.crypto.internal.bigmod.Bigmod.Modulus_asInterface) class Modulus_static_extension {
    @:keep
    @:tdfield
    static public function nat( _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L394"
        return (@:checkr _m ?? throw "null pointer dereference")._nat;
    }
    @:keep
    @:tdfield
    static public function bitLen( _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.GoInt {
        @:recv var _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L389"
        return ((((@:checkr (@:checkr _m ?? throw "null pointer dereference")._nat ?? throw "null pointer dereference")._limbs.length) * (32 : go.GoInt) : go.GoInt) - ((@:checkr _m ?? throw "null pointer dereference")._leading : go.GoInt) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function size( _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.GoInt {
        @:recv var _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L384"
        return (((_m.bitLen() + (7 : go.GoInt) : go.GoInt)) / (8 : go.GoInt) : go.GoInt);
    }
}
