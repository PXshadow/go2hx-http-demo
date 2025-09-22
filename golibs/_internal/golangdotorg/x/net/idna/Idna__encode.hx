package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function _encode(_prefix:go.GoString, _s:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        var _output = (new go.Slice<go.GoUInt8>((_prefix.length : go.GoInt).toBasic(), (((_prefix.length) + (1 : go.GoInt) : go.GoInt) + ((2 : go.GoInt) * (_s.length) : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L107"
        _output.__copyTo__(_prefix);
        var __tv0 = ((0 : go.GoInt32) : go.GoInt32), __tv1 = (128 : go.GoInt32), __tv2 = (72 : go.GoInt32);
var _bias = __tv2, _n = __tv1, _delta = __tv0;
        var __tv0 = ((0 : go.GoInt32) : go.GoInt32), __tv1 = ((0 : go.GoInt32) : go.GoInt32);
var _remaining = __tv1, _b = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L110"
        if (_s != null) for (__0 => _r in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L111"
            if ((_r < (128 : go.GoInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L112"
                _b++;
                _output = (_output.__append__((_r : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L115"
                _remaining++;
            };
        };
        var _h = (_b : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L119"
        if ((_b > (0 : go.GoInt32) : Bool)) {
            _output = (_output.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        var _overflow = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L123"
        while (_remaining != ((0 : go.GoInt32))) {
            var _m = ((2147483647 : go.GoInt32) : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L125"
            if (_s != null) for (__1 => _r in _s) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L126"
                if (((_m > _r : Bool) && (_r >= _n : Bool) : Bool)) {
                    _m = _r;
                };
            };
            {
                var __tmp__ = _internal.golangdotorg.x.net.idna.Idna__madd._madd(_delta, (_m - _n : go.GoInt32), (_h + (1 : go.GoInt32) : go.GoInt32));
                _delta = @:tmpset0 __tmp__._0;
                _overflow = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L131"
            if (_overflow) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L132"
                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _internal.golangdotorg.x.net.idna.Idna__punyerror._punyError(_s?.__copy__()) };
            };
            _n = _m;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L135"
            if (_s != null) for (__2 => _r in _s) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L136"
                if ((_r < _n : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L137"
                    _delta++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L138"
                    if ((_delta < (0 : go.GoInt32) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L139"
                        return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _internal.golangdotorg.x.net.idna.Idna__punyerror._punyError(_s?.__copy__()) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L141"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L143"
                if ((_r > _n : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L144"
                    continue;
                };
                var _q = (_delta : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L147"
                {
                    var _k = (36 : go.GoInt32);
                    while (true) {
                        var _t = (_k - _bias : go.GoInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L149"
                        if ((_k <= _bias : Bool)) {
                            _t = (1 : go.GoInt32);
                        } else if ((_k >= (_bias + (26 : go.GoInt32) : go.GoInt32) : Bool)) {
                            _t = (26 : go.GoInt32);
                        };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L154"
                        if ((_q < _t : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L155"
                            break;
                        };
_output = (_output.__append__(_internal.golangdotorg.x.net.idna.Idna__encodedigit._encodeDigit((_t + (((_q - _t : go.GoInt32)) % (((36 : go.GoInt32) - _t : go.GoInt32)) : go.GoInt32) : go.GoInt32))) : go.Slice<go.GoUInt8>);
_q = (((_q - _t : go.GoInt32)) / (((36 : go.GoInt32) - _t : go.GoInt32)) : go.GoInt32);
                        _k = (_k + ((36 : go.GoInt32)) : go.GoInt32);
                    };
                };
                _output = (_output.__append__(_internal.golangdotorg.x.net.idna.Idna__encodedigit._encodeDigit(_q)) : go.Slice<go.GoUInt8>);
                _bias = _internal.golangdotorg.x.net.idna.Idna__adapt._adapt(_delta, (_h + (1 : go.GoInt32) : go.GoInt32), _h == (_b));
                _delta = (0 : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L163"
                _h++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L164"
                _remaining--;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L166"
            _delta++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L167"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L169"
        return { _0 : (_output : go.GoString)?.__copy__(), _1 : (null : go.Error) };
    }
