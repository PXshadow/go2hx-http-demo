package go._internal.crypto.internal.boring;
@:keep @:allow(go._internal.crypto.internal.boring.Boring.PrivateKeyECDH_asInterface) class PrivateKeyECDH_static_extension {
    @:keep
    @:tdfield
    static public function publicKey( _:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyecdh.PrivateKeyECDH>):{ var _0 : go.Ref<go._internal.crypto.internal.boring.Boring_publickeyecdh.PublicKeyECDH>; var _1 : go.Error; } {
        @:recv var _:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyecdh.PrivateKeyECDH> = _;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/boring/notboring.go#L122"
        throw new go.AnyInterface(("boringcrypto: not available" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
}
