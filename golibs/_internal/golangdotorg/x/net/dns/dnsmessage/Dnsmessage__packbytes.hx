package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _packBytes(_msg:go.Slice<go.GoUInt8>, _field:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1883"
        return (_msg.__append__(...(_field : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
