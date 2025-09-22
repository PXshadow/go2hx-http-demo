package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.OPTResource_asInterface) class OPTResource_static_extension {
    @:keep
    @:tdfield
    static public function goString( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource>):go.GoString {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource> = _r;
        var _s = (("dnsmessage.OPTResource{Options: []dnsmessage.Option{" : go.GoString) : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2629"
        if (((@:checkr _r ?? throw "null pointer dereference").options.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2630"
            return (_s + ("}}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
        };
        _s = (_s + ((@:checkr _r ?? throw "null pointer dereference").options[(0 : go.GoInt)].goString())?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2633"
        if (((@:checkr _r ?? throw "null pointer dereference").options.__slice__((1 : go.GoInt)) : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option.Option>) != null) for (__0 => _o in ((@:checkr _r ?? throw "null pointer dereference").options.__slice__((1 : go.GoInt)) : go.Slice<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_option.Option>)) {
            _s = (_s + (((", " : go.GoString) + _o.goString()?.__copy__() : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2636"
        return (_s + ("}}" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _pack( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource>, _msg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2617"
        if ((@:checkr _r ?? throw "null pointer dereference").options != null) for (__0 => _opt in (@:checkr _r ?? throw "null pointer dereference").options) {
            _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packuint16._packUint16(_msg, _opt.code);
            var _l = (_opt.data.length : go.GoUInt16);
            _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packuint16._packUint16(_msg, _l);
            _msg = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__packbytes._packBytes(_msg, _opt.data);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2623"
        return { _0 : _msg, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _realType( _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource>):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_ {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_optresource.OPTResource> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2613"
        return (41 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_);
    }
}
