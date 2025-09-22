package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _packText(_msg:go.Slice<go.GoUInt8>, _field:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _l = (_field.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1860"
        if ((_l > (255 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1861"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errstringtoolong._errStringTooLong };
        };
        _msg = (_msg.__append__((_l : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _msg = (_msg.__append__(...(_field : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1866"
        return { _0 : _msg, _1 : (null : go.Error) };
    }
