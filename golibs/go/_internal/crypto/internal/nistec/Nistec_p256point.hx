package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
@:structInit @:using(go._internal.crypto.internal.nistec.Nistec_p256point_static_extension.P256Point_static_extension) @:using(go._internal.crypto.internal.nistec.Nistec_p256point_static_extension.P256Point_static_extension) class P256Point {
    public var _x : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = (null : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>);
    public var _y : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = (null : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>);
    public var _z : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = (null : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>);
    public function new(?_x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, ?_y:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, ?_z:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>) {
        if (_x != null) this._x = _x;
        if (_y != null) this._y = _y;
        if (_z != null) this._z = _z;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_x", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element }) }, optional : false }, { name : "_y", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element }) }, optional : false }, { name : "_z", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element }) }, optional : false }])));
    public function __copy__() {
        return new P256Point(_x, _y, _z);
    }
}
