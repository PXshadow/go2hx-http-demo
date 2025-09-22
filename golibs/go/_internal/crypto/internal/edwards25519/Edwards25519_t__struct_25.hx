package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:local @:using(go._internal.crypto.internal.edwards25519.Edwards25519_t__struct_25_static_extension.T__struct_25_static_extension) @:using(go._internal.crypto.internal.edwards25519.Edwards25519_t__struct_25_static_extension.T__struct_25_static_extension) @:using(go._internal.crypto.internal.edwards25519.Edwards25519_t__struct_25_static_extension.T__struct_25_static_extension) typedef T__struct_25 = {
    public var _table : go.GoArray<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinelookuptable.T_affineLookupTable>;
    public var _initOnce : go._internal.sync.Sync_once.Once;
};
