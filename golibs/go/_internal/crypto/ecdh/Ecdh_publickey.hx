package go._internal.crypto.ecdh;
@:structInit @:using(go._internal.crypto.ecdh.Ecdh_publickey_static_extension.PublicKey_static_extension) @:using(go._internal.crypto.ecdh.Ecdh_publickey_static_extension.PublicKey_static_extension) class PublicKey {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new PublicKey();
    }
}
