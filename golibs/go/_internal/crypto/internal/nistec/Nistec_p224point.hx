package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
@:structInit @:using(go._internal.crypto.internal.nistec.Nistec_p224point_static_extension.P224Point_static_extension) @:using(go._internal.crypto.internal.nistec.Nistec_p224point_static_extension.P224Point_static_extension) class P224Point {
    public var _x : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = (null : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>);
    public var _y : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = (null : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>);
    public var _z : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = (null : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>);
    public function new(?_x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, ?_y:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, ?_z:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>) {
        if (_x != null) this._x = _x;
        if (_y != null) this._y = _y;
        if (_z != null) this._z = _z;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_x", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element }) }, optional : false }, { name : "_y", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element }) }, optional : false }, { name : "_z", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element }) }, optional : false }])));
    public function __copy__() {
        return new P224Point(_x, _y, _z);
    }
}
