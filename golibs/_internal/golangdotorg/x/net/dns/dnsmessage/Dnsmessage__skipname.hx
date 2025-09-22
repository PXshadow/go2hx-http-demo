package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _skipName(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _c_185:go.GoInt = (0 : go.GoInt);
        var loopBreak = false;
        var _newOff_184:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _newOff_184 = _off;
                    _gotoNext = 3236138i64;
                } else if (__value__ == (3236138i64)) {
                    0i64;
                    loopBreak = false;
                    _gotoNext = 3236145i64;
                } else if (__value__ == (3236145i64)) {
                    //"file:///#L0"
                    if (!loopBreak) {
                        _gotoNext = 3236149i64;
                    } else {
                        _gotoNext = 3236717i64;
                    };
                } else if (__value__ == (3236149i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2095"
                    if ((_newOff_184 >= (_msg.length) : Bool)) {
                        _gotoNext = 3236175i64;
                    } else {
                        _gotoNext = 3236209i64;
                    };
                } else if (__value__ == (3236175i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2096"
                    return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errbaselen._errBaseLen };
                    _gotoNext = 3236209i64;
                } else if (__value__ == (3236209i64)) {
                    _c_185 = (_msg[(_newOff_184 : go.GoInt)] : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2099"
                    _newOff_184++;
                    _gotoNext = 3236244i64;
                } else if (__value__ == (3236244i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2100"
                    {
                        final __value__ = (_c_185 & (192 : go.GoInt) : go.GoInt);
                        if (__value__ == ((0 : go.GoInt))) {
                            _gotoNext = 3236264i64;
                        } else if (__value__ == ((192 : go.GoInt))) {
                            _gotoNext = 3236459i64;
                        } else {
                            _gotoNext = 3236629i64;
                        };
                    };
                } else if (__value__ == (3236264i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2102"
                    if (_c_185 == ((0 : go.GoInt))) {
                        _gotoNext = 3236291i64;
                    } else {
                        _gotoNext = 3236387i64;
                    };
                } else if (__value__ == (3236291i64)) {
                    loopBreak = true;
                    _gotoNext = 3236145i64;
                } else if (__value__ == (3236387i64)) {
                    _newOff_184 = (_newOff_184 + (_c_185) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2108"
                    if ((_newOff_184 > (_msg.length) : Bool)) {
                        _gotoNext = 3236423i64;
                    } else {
                        _gotoNext = 3236145i64;
                    };
                } else if (__value__ == (3236423i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2109"
                    return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errcalclen._errCalcLen };
                    _gotoNext = 3236145i64;
                } else if (__value__ == (3236459i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2115"
                    _newOff_184++;
                    loopBreak = true;
                    _gotoNext = 3236145i64;
                } else if (__value__ == (3236629i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2121"
                    return { _0 : _off, _1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__errreserved._errReserved };
                    _gotoNext = 3236145i64;
                } else if (__value__ == (3236717i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2125"
                    return { _0 : _newOff_184, _1 : (null : go.Error) };
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
