package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.CNAMEResource_asInterface) class CNAMEResource_static_extension {
    @:keep
    @:tdfield
    static public function goString( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresource.CNAMEResource>):go.GoString {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresource.CNAMEResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2238"
        return ((("dnsmessage.CNAMEResource{CNAME: " : go.GoString) + (@:checkr _r ?? throw "null pointer dereference").cNAME.goString()?.__copy__() : go.GoString) + ("}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _pack( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresource.CNAMEResource>, _msg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresource.CNAMEResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2233"
        return (@:checkr _r ?? throw "null pointer dereference").cNAME._pack(_msg, _compression, _compressionOff);
    }
    @:keep
    @:tdfield
    static public function _realType( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresource.CNAMEResource>):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_ {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_cnameresource.CNAMEResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2228"
        return (5 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_);
    }
}
