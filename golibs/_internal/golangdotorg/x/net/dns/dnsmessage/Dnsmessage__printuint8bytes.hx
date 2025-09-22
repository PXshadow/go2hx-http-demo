package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _printUint8Bytes(_buf:go.Slice<go.GoUInt8>, _i:go.GoUInt8):go.Slice<go.GoUInt8> {
        var _b = (_i : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L174"
        if ((_i >= (100 : go.GoUInt8) : Bool)) {
            _buf = (_buf.__append__(((_b / (100 : go.GoUInt8) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L177"
        if ((_i >= (10 : go.GoUInt8) : Bool)) {
            _buf = (_buf.__append__((((_b / (10 : go.GoUInt8) : go.GoUInt8) % (10 : go.GoUInt8) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L180"
        return (_buf.__append__(((_b % (10 : go.GoUInt8) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
