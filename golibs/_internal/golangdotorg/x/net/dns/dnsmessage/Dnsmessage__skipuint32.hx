package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _skipUint32(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1851"
        if (((_off + (4 : go.GoInt) : go.GoInt) > (_msg.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1852"
            return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errbaselen._errBaseLen };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1854"
        return { _0 : (_off + (4 : go.GoInt) : go.GoInt), _1 : (null : go.Error) };
    }
