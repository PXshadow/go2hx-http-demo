package go._internal.crypto.internal.edwards25519.field;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:structInit @:using(go._internal.crypto.internal.edwards25519.field.Field_element_static_extension.Element_static_extension) @:using(go._internal.crypto.internal.edwards25519.field.Field_element_static_extension.Element_static_extension) class Element {
    public var _l0 : go.GoUInt64 = 0;
    public var _l1 : go.GoUInt64 = 0;
    public var _l2 : go.GoUInt64 = 0;
    public var _l3 : go.GoUInt64 = 0;
    public var _l4 : go.GoUInt64 = 0;
    public function new(?_l0:go.GoUInt64, ?_l1:go.GoUInt64, ?_l2:go.GoUInt64, ?_l3:go.GoUInt64, ?_l4:go.GoUInt64) {
        if (_l0 != null) this._l0 = _l0;
        if (_l1 != null) this._l1 = _l1;
        if (_l2 != null) this._l2 = _l2;
        if (_l3 != null) this._l3 = _l3;
        if (_l4 != null) this._l4 = _l4;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_l0", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_l1", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_l2", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_l3", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_l4", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }])));
    public function __copy__() {
        return new Element(_l0, _l1, _l2, _l3, _l4);
    }
}
