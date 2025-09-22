package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _skipUint16(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1797"
        if (((_off + (2 : go.GoInt) : go.GoInt) > (_msg.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1798"
            return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errbaselen._errBaseLen };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1800"
        return { _0 : (_off + (2 : go.GoInt) : go.GoInt), _1 : (null : go.Error) };
    }
