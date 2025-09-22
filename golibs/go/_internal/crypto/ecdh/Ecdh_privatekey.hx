package go._internal.crypto.ecdh;
@:structInit @:using(go._internal.crypto.ecdh.Ecdh_privatekey_static_extension.PrivateKey_static_extension) @:using(go._internal.crypto.ecdh.Ecdh_privatekey_static_extension.PrivateKey_static_extension) class PrivateKey {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new PrivateKey();
    }
}
