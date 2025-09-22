package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:structInit @:using(go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached_static_extension.T_projCached_static_extension) @:using(go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached_static_extension.T_projCached_static_extension) class T_projCached {
    public var yplusX : go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
    public var yminusX : go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
    public var z : go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
    public var t2d : go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
    public function new(?yplusX:go._internal.crypto.internal.edwards25519.field.Field_element.Element, ?yminusX:go._internal.crypto.internal.edwards25519.field.Field_element.Element, ?z:go._internal.crypto.internal.edwards25519.field.Field_element.Element, ?t2d:go._internal.crypto.internal.edwards25519.field.Field_element.Element) {
        if (yplusX != null) this.yplusX = yplusX;
        if (yminusX != null) this.yminusX = yminusX;
        if (z != null) this.z = z;
        if (t2d != null) this.t2d = t2d;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "yplusX", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement }, optional : false }, { name : "yminusX", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement }, optional : false }, { name : "z", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement }, optional : false }, { name : "t2d", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement }, optional : false }])));
    public function __copy__() {
        return new T_projCached(yplusX, yminusX, z, t2d);
    }
}
