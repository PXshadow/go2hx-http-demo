package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.TXTResource_asInterface) class TXTResource_static_extension {
    @:keep
    @:tdfield
    static public function goString( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource>):go.GoString {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource> = _r;
        var _s = (("dnsmessage.TXTResource{TXT: []string{" : go.GoString) : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2450"
        if (((@:checkr _r ?? throw "null pointer dereference").tXT.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2451"
            return (_s + ("}}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
        };
        _s = (_s + ((("\"" : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printstring._printString(((@:checkr _r ?? throw "null pointer dereference").tXT[(0 : go.GoInt)] : go.Slice<go.GoUInt8>))?.__copy__() : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2454"
        if (((@:checkr _r ?? throw "null pointer dereference").tXT.__slice__((1 : go.GoInt)) : go.Slice<go.GoString>) != null) for (__0 => _t in ((@:checkr _r ?? throw "null pointer dereference").tXT.__slice__((1 : go.GoInt)) : go.Slice<go.GoString>)) {
            _s = (_s + ((("\", \"" : go.GoString) + _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printstring._printString((_t : go.Slice<go.GoUInt8>))?.__copy__() : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2457"
        return (_s + ("\"}}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _pack( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource>, _msg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource> = _r;
        var _oldMsg = _msg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2437"
        if ((@:checkr _r ?? throw "null pointer dereference").tXT != null) for (__0 => _s in (@:checkr _r ?? throw "null pointer dereference").tXT) {
            var _err:go.Error = (null : go.Error);
            {
                var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packtext._packText(_msg, _s?.__copy__());
                _msg = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2440"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2441"
                return { _0 : _oldMsg, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2444"
        return { _0 : _msg, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _realType( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource>):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_ {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_txtresource.TXTResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2431"
        return (16 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_);
    }
}
