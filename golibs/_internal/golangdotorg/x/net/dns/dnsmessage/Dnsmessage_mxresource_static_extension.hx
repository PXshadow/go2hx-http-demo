package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.MXResource_asInterface) class MXResource_static_extension {
    @:keep
    @:tdfield
    static public function goString( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresource.MXResource>):go.GoString {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresource.MXResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2272"
        return (((((("dnsmessage.MXResource{Pref: " : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint16._printUint16((@:checkr _r ?? throw "null pointer dereference").pref)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("MX: " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _r ?? throw "null pointer dereference").mX.goString()?.__copy__() : go.GoString) + ("}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _pack( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresource.MXResource>, _msg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresource.MXResource> = _r;
        var _oldMsg = _msg;
        _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packuint16._packUint16(_msg, (@:checkr _r ?? throw "null pointer dereference").pref);
        var __tmp__ = (@:checkr _r ?? throw "null pointer dereference").mX._pack(_msg, _compression, _compressionOff), _msg:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2264"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2265"
            return { _0 : _oldMsg, _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("MXResource.MX" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2267"
        return { _0 : _msg, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _realType( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresource.MXResource>):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_ {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_mxresource.MXResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2256"
        return (15 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_);
    }
}
