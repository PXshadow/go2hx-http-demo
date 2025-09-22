package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _unpackText(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1870"
        if ((_off >= (_msg.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1871"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _off, _2 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errbaselen._errBaseLen };
        };
        var _beginOff = (_off + (1 : go.GoInt) : go.GoInt);
        var _endOff = (_beginOff + (_msg[(_off : go.GoInt)] : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1875"
        if ((_endOff > (_msg.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1876"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _off, _2 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errcalclen._errCalcLen };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1878"
        return { _0 : ((_msg.__slice__(_beginOff, _endOff) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__(), _1 : _endOff, _2 : (null : go.Error) };
    }
