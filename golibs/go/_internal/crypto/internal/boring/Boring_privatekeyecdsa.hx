package go._internal.crypto.internal.boring;
@:structInit @:using(go._internal.crypto.internal.boring.Boring_privatekeyecdsa_static_extension.PrivateKeyECDSA_static_extension) @:using(go._internal.crypto.internal.boring.Boring_privatekeyecdsa_static_extension.PrivateKeyECDSA_static_extension) class PrivateKeyECDSA {
    @:optional
    public var __0 : go.GoInt = 0;
    public function new(?__0:go.GoInt) {
        if (__0 != null) this.__0 = __0;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "__0", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new PrivateKeyECDSA(__0);
    }
}
