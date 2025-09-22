package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:structInit @:using(go._internal.crypto.internal.edwards25519.Edwards25519_t_projlookuptable_static_extension.T_projLookupTable_static_extension) @:using(go._internal.crypto.internal.edwards25519.Edwards25519_t_projlookuptable_static_extension.T_projLookupTable_static_extension) class T_projLookupTable {
    public var _points : go.GoArray<go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached> = new go.GoArray<go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached>(8, 8, ...[for (i in 0 ... (8 > 8 ? 8 : 8 : go.GoInt).toBasic()) ({} : go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached)]);
    public function new(?_points:go.GoArray<go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached>) {
        if (_points != null) this._points = _points;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_points", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projcacheddott_projcached.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projcacheddotT_projCached }, 8) }, optional : false }])));
    public function __copy__() {
        return new T_projLookupTable(_points);
    }
}
