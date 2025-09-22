package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
@:keep @:allow(_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305.MAC_asInterface) class MAC_static_extension {
    @:keep
    @:tdfield
    static public function verify( _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC>, _expected:go.Slice<go.GoUInt8>):Bool {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC> = _h;
        var _mac:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L96"
        (@:checkr _h ?? throw "null pointer dereference")._mac.sum((go.Go.setRef(_mac, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        (@:checkr _h ?? throw "null pointer dereference")._finalized = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L98"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_expected, (_mac.__slice__(0) : go.Slice<go.GoUInt8>)) == ((1 : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function sum( _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC>, _b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC> = _h;
        var _mac:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L87"
        (@:checkr _h ?? throw "null pointer dereference")._mac.sum((go.Go.setRef(_mac, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        (@:checkr _h ?? throw "null pointer dereference")._finalized = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L89"
        return (_b.__append__(...((_mac.__slice__(0) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function write( _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC> = _h;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L77"
        if ((@:checkr _h ?? throw "null pointer dereference")._finalized) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L78"
            throw new go.AnyInterface(("poly1305: write to MAC after Sum or Verify" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L80"
        return ({
            @:explicitConversion final __tmp__ = (@:checkr _h ?? throw "null pointer dereference")._mac.write(_p);
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
    @:keep
    @:tdfield
    static public function size( _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC>):go.GoInt {
        @:recv var _h:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_mac.MAC> = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L70"
        return (16 : go.GoInt);
    }
}
