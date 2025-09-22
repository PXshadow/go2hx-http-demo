package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _unpackUint16(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : go.GoUInt16; var _1 : go.GoInt; var _2 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1790"
        if (((_off + (2 : go.GoInt) : go.GoInt) > (_msg.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1791"
            return { _0 : (0 : go.GoUInt16), _1 : _off, _2 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errbaselen._errBaseLen };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1793"
        return { _0 : (((_msg[(_off : go.GoInt)] : go.GoUInt16) << (8i64 : go.GoUInt64) : go.GoUInt16) | (_msg[(_off + (1 : go.GoInt) : go.GoInt)] : go.GoUInt16) : go.GoUInt16), _1 : (_off + (2 : go.GoInt) : go.GoInt), _2 : (null : go.Error) };
    }
