package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _printPaddedUint8(_i:go.GoUInt8):go.GoString {
        var _b = (_i : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L165"
        return ((new go.Slice<go.GoUInt8>(3, 3, ...[((_b / (100 : go.GoUInt8) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8), (((_b / (10 : go.GoUInt8) : go.GoUInt8) % (10 : go.GoUInt8) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8), ((_b % (10 : go.GoUInt8) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
    }
