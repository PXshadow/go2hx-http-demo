package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _unpackUint32(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : go.GoUInt32; var _1 : go.GoInt; var _2 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1843"
        if (((_off + (4 : go.GoInt) : go.GoInt) > (_msg.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1844"
            return { _0 : (0u32 : go.GoUInt32), _1 : _off, _2 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errbaselen._errBaseLen };
        };
        var _v = (((((_msg[(_off : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) | ((_msg[(_off + (1 : go.GoInt) : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_msg[(_off + (2 : go.GoInt) : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | (_msg[(_off + (3 : go.GoInt) : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1847"
        return { _0 : _v, _1 : (_off + (4 : go.GoInt) : go.GoInt), _2 : (null : go.Error) };
    }
