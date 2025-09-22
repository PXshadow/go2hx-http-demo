package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:structInit @:using(go._internal.crypto.internal.edwards25519.Edwards25519_t_affinelookuptable_static_extension.T_affineLookupTable_static_extension) @:using(go._internal.crypto.internal.edwards25519.Edwards25519_t_affinelookuptable_static_extension.T_affineLookupTable_static_extension) class T_affineLookupTable {
    public var _points : go.GoArray<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached> = new go.GoArray<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached>(8, 8, ...[for (i in 0 ... (8 > 8 ? 8 : 8 : go.GoInt).toBasic()) ({} : go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached)]);
    public function new(?_points:go.GoArray<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached>) {
        if (_points != null) this._points = _points;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_points", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_affinecacheddott_affinecached.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_affinecacheddotT_affineCached }, 8) }, optional : false }])));
    public function __copy__() {
        return new T_affineLookupTable(_points);
    }
}
