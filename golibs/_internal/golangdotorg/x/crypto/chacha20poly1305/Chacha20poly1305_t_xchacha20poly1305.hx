package _internal.golangdotorg.x.crypto.chacha20poly1305;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
import _internal.golangdotorg.x.crypto.chacha20.Chacha20;
import _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305;
@:structInit @:using(_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305_static_extension.T_xchacha20poly1305_static_extension) @:using(_internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_t_xchacha20poly1305_static_extension.T_xchacha20poly1305_static_extension) class T_xchacha20poly1305 {
    public var _key : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
    public function new(?_key:go.GoArray<go.GoUInt8>) {
        if (_key != null) this._key = _key;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_key", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32) }, optional : false }])));
    public function __copy__() {
        return new T_xchacha20poly1305(_key);
    }
}
