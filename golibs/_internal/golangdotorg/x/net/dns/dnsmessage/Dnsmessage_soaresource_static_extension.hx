package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.SOAResource_asInterface) class SOAResource_static_extension {
    @:keep
    @:tdfield
    static public function goString( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresource.SOAResource>):go.GoString {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresource.SOAResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2382"
        return ((((((((((((((((((((("dnsmessage.SOAResource{NS: " : go.GoString) + (@:checkr _r ?? throw "null pointer dereference").nS.goString()?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("MBox: " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _r ?? throw "null pointer dereference").mBox.goString()?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Serial: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint32._printUint32((@:checkr _r ?? throw "null pointer dereference").serial)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Refresh: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint32._printUint32((@:checkr _r ?? throw "null pointer dereference").refresh)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Retry: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint32._printUint32((@:checkr _r ?? throw "null pointer dereference").retry)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("Expire: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint32._printUint32((@:checkr _r ?? throw "null pointer dereference").expire)?.__copy__() : go.GoString) + (", " : go.GoString)?.__copy__() : go.GoString) + ("MinTTL: " : go.GoString)?.__copy__() : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint32._printUint32((@:checkr _r ?? throw "null pointer dereference").minTTL)?.__copy__() : go.GoString) + ("}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _pack( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresource.SOAResource>, _msg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresource.SOAResource> = _r;
        var _oldMsg = _msg;
        var __tmp__ = (@:checkr _r ?? throw "null pointer dereference").nS._pack(_msg, _compression, _compressionOff), _msg:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2366"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2367"
            return { _0 : _oldMsg, _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("SOAResource.NS" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
        };
        {
            var __tmp__ = (@:checkr _r ?? throw "null pointer dereference").mBox._pack(_msg, _compression, _compressionOff);
            _msg = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2370"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2371"
            return { _0 : _oldMsg, _1 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError(("SOAResource.MBox" : go.GoString), _err) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) : go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_nestederror.T_nestedError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotdnsmessage_t_nestederrordott_nestederror.__type___internaldotgolangdotorgdotxdotnetdotdnsdotdnsmessagedotDnsmessage_t_nestederrordotT_nestedError })) };
        };
        _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packuint32._packUint32(_msg, (@:checkr _r ?? throw "null pointer dereference").serial);
        _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packuint32._packUint32(_msg, (@:checkr _r ?? throw "null pointer dereference").refresh);
        _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packuint32._packUint32(_msg, (@:checkr _r ?? throw "null pointer dereference").retry);
        _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packuint32._packUint32(_msg, (@:checkr _r ?? throw "null pointer dereference").expire);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2377"
        return { _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packuint32._packUint32(_msg, (@:checkr _r ?? throw "null pointer dereference").minTTL), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _realType( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresource.SOAResource>):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_ {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_soaresource.SOAResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2359"
        return (6 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_);
    }
}
