package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _packUint32(_msg:go.Slice<go.GoUInt8>, _field:go.GoUInt32):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1833"
        return (_msg.__append__(((_field >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_field >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_field >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), (_field : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
