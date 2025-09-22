package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.AAAAResource_asInterface) class AAAAResource_static_extension {
    @:keep
    @:tdfield
    static public function _pack( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aaaaresource.AAAAResource>, _msg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aaaaresource.AAAAResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2577"
        return { _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packbytes._packBytes(_msg, ((@:checkr _r ?? throw "null pointer dereference").aAAA.__slice__(0) : go.Slice<go.GoUInt8>)), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function goString( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aaaaresource.AAAAResource>):go.GoString {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aaaaresource.AAAAResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2571"
        return ((("dnsmessage.AAAAResource{AAAA: [16]byte{" : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printbyteslice._printByteSlice(((@:checkr _r ?? throw "null pointer dereference").aAAA.__slice__(0) : go.Slice<go.GoUInt8>))?.__copy__() : go.GoString) + ("}}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _realType( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aaaaresource.AAAAResource>):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_ {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aaaaresource.AAAAResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2566"
        return (28 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_);
    }
}
