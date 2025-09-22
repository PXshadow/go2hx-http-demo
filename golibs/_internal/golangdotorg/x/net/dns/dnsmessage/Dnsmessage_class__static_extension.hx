package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage.Class__asInterface) class Class__static_extension {
    @:keep
    @:tdfield
    static public function goString( _c:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class_.Class_):go.GoString {
        @:recv var _c:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class_.Class_ = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L111"
        {
            var __tmp__ = (_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__classnames._classNames != null && _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__classnames._classNames.__exists__(_c) ? { _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__classnames._classNames[_c], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _n:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L112"
                return (("dnsmessage." : go.GoString) + _n?.__copy__() : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L114"
        return _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint16._printUint16((_c : go.GoUInt16))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function string( _c:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class_.Class_):go.GoString {
        @:recv var _c:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class_.Class_ = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L103"
        {
            var __tmp__ = (_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__classnames._classNames != null && _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__classnames._classNames.__exists__(_c) ? { _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__classnames._classNames[_c], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _n:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L104"
                return _n?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L106"
        return _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint16._printUint16((_c : go.GoUInt16))?.__copy__();
    }
}
