package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _printString(_str:go.Slice<go.GoUInt8>):go.GoString {
        var _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (_str.length)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L200"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_str.length) : Bool)) {
                var _c = (_str[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L202"
                if ((((((_c == ((46 : go.GoUInt8)) || _c == ((45 : go.GoUInt8)) : Bool) || _c == ((32 : go.GoUInt8)) : Bool) || (((65 : go.GoUInt8) <= _c : Bool) && (_c <= (90 : go.GoUInt8) : Bool) : Bool) : Bool) || (((97 : go.GoUInt8) <= _c : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool) : Bool) || (((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool) : Bool)) {
                    _buf = (_buf.__append__(_c) : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L207"
                    {
                        _i++;
                        continue;
                    };
                };
var _upper = (_c >> (4i64 : go.GoUInt64) : go.GoUInt8);
var _lower = (((_c << (4i64 : go.GoUInt64) : go.GoUInt8)) >> (4i64 : go.GoUInt64) : go.GoUInt8);
_buf = (_buf.__append__((92 : go.GoUInt8), (120 : go.GoUInt8), ("0123456789abcdef" : go.GoString)[(_upper : go.GoInt)], ("0123456789abcdef" : go.GoString)[(_lower : go.GoInt)]) : go.Slice<go.GoUInt8>);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L220"
        return (_buf : go.GoString)?.__copy__();
    }
