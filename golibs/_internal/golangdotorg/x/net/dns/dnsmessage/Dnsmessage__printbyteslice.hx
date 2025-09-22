package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _printByteSlice(_b:go.Slice<go.GoUInt8>):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L184"
        if ((_b.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L185"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), ((5 : go.GoInt) * (_b.length) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _buf = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint8bytes._printUint8Bytes(_buf, (_b[(0 : go.GoInt)] : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L189"
        if ((_b.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>) != null) for (__0 => _n in (_b.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>)) {
            _buf = (_buf.__append__((44 : go.GoUInt8), (32 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _buf = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__printuint8bytes._printUint8Bytes(_buf, (_n : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L193"
        return (_buf : go.GoString)?.__copy__();
    }
