package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _printUint32(_i:go.GoUInt32):go.GoString {
        var _buf = (new go.Slice<go.GoUInt8>((10 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L230"
        {
            var __tv0 = _buf, __tv1 = ((1000000000u32 : go.GoUInt32) : go.GoUInt32);
var _d = __tv1, _b = __tv0;
            while ((_d > (0u32 : go.GoUInt32) : Bool)) {
                _b[(0 : go.GoInt)] = ((((_i / _d : go.GoUInt32) % (10u32 : go.GoUInt32) : go.GoUInt32) + (48u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L232"
                if (((_b[(0 : go.GoInt)] == ((48 : go.GoUInt8)) && (_b.length) == ((_buf.length)) : Bool) && ((_buf.length) > (1 : go.GoInt) : Bool) : Bool)) {
                    _buf = (_buf.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
                };
_b = (_b.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
_i = (_i % (_d) : go.GoUInt32);
                _d = (_d / ((10u32 : go.GoUInt32)) : go.GoUInt32);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L238"
        return (_buf : go.GoString)?.__copy__();
    }
