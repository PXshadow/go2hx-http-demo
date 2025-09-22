package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:structInit @:using(go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1_static_extension.T_projP1xP1_static_extension) @:using(go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1_static_extension.T_projP1xP1_static_extension) class T_projP1xP1 {
    public var x : go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
    public var y : go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
    public var z : go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
    public var t : go._internal.crypto.internal.edwards25519.field.Field_element.Element = ({} : go._internal.crypto.internal.edwards25519.field.Field_element.Element);
    public function new(?x:go._internal.crypto.internal.edwards25519.field.Field_element.Element, ?y:go._internal.crypto.internal.edwards25519.field.Field_element.Element, ?z:go._internal.crypto.internal.edwards25519.field.Field_element.Element, ?t:go._internal.crypto.internal.edwards25519.field.Field_element.Element) {
        if (x != null) this.x = x;
        if (y != null) this.y = y;
        if (z != null) this.z = z;
        if (t != null) this.t = t;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "x", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement }, optional : false }, { name : "y", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement }, optional : false }, { name : "z", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement }, optional : false }, { name : "t", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement }, optional : false }])));
    public function __copy__() {
        return new T_projP1xP1(x, y, z, t);
    }
}
