package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function _decode(_encoded:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L35"
        if (_encoded == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L36"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (null : go.Error) };
        };
        var _pos = ((1 : go.GoInt) + go._internal.strings.Strings_lastindex.lastIndex(_encoded?.__copy__(), ("-" : go.GoString)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L39"
        if (_pos == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L40"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _internal.golangdotorg.x.net.idna.Idna__punyerror._punyError(_encoded?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L42"
        if (_pos == ((_encoded.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L43"
            return { _0 : (_encoded.__slice__(0, ((_encoded.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__(), _1 : (null : go.Error) };
        };
        var _output = (new go.Slice<go.GoInt32>((0 : go.GoInt).toBasic(), (_encoded.length)).__setNumber32__() : go.Slice<go.GoInt32>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L46"
        if (_pos != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L47"
            if ((_encoded.__slice__(0, (_pos - (1 : go.GoInt) : go.GoInt)) : go.GoString) != null) for (__0 => _r in (_encoded.__slice__(0, (_pos - (1 : go.GoInt) : go.GoInt)) : go.GoString)) {
                _output = (_output.__append__(_r) : go.Slice<go.GoInt32>);
            };
        };
        var __tv0 = ((0 : go.GoInt32) : go.GoInt32), __tv1 = (128 : go.GoInt32), __tv2 = (72 : go.GoInt32);
var _bias = __tv2, _n = __tv1, _i = __tv0;
        var _overflow = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L53"
        while ((_pos < (_encoded.length) : Bool)) {
            var __tv0 = (_i : go.GoInt32), __tv1 = ((1 : go.GoInt32) : go.GoInt32);
var _w = __tv1, _oldI = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L55"
            {
                var _k = (36 : go.GoInt32);
                while (true) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L56"
                    if (_pos == ((_encoded.length))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L57"
                        return { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : _internal.golangdotorg.x.net.idna.Idna__punyerror._punyError(_encoded.__copy__()) };
                    };
var __tmp__ = _internal.golangdotorg.x.net.idna.Idna__decodedigit._decodeDigit(_encoded[(_pos : go.GoInt)]), _digit:go.GoInt32 = __tmp__._0, _ok:Bool = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L60"
                    if (!_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L61"
                        return { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : _internal.golangdotorg.x.net.idna.Idna__punyerror._punyError(_encoded.__copy__()) };
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L63"
                    _pos++;
{
                        var __tmp__ = _internal.golangdotorg.x.net.idna.Idna__madd._madd(_i, _digit, _w);
                        _i = @:tmpset0 __tmp__._0;
                        _overflow = @:tmpset0 __tmp__._1;
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L65"
                    if (_overflow) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L66"
                        return { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : _internal.golangdotorg.x.net.idna.Idna__punyerror._punyError(_encoded.__copy__()) };
                    };
var _t = (_k - _bias : go.GoInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L69"
                    if ((_k <= _bias : Bool)) {
                        _t = (1 : go.GoInt32);
                    } else if ((_k >= (_bias + (26 : go.GoInt32) : go.GoInt32) : Bool)) {
                        _t = (26 : go.GoInt32);
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L74"
                    if ((_digit < _t : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L75"
                        break;
                    };
{
                        var __tmp__ = _internal.golangdotorg.x.net.idna.Idna__madd._madd((0 : go.GoInt32), _w, ((36 : go.GoInt32) - _t : go.GoInt32));
                        _w = @:tmpset0 __tmp__._0;
                        _overflow = @:tmpset0 __tmp__._1;
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L78"
                    if (_overflow) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L79"
                        return { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : _internal.golangdotorg.x.net.idna.Idna__punyerror._punyError(_encoded.__copy__()) };
                    };
                    _k = (_k + ((36 : go.GoInt32)) : go.GoInt32);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L82"
            if (((_output.length) >= (1024 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L83"
                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _internal.golangdotorg.x.net.idna.Idna__punyerror._punyError(_encoded?.__copy__()) };
            };
            var _x = (((_output.length) + (1 : go.GoInt) : go.GoInt) : go.GoInt32);
            _bias = _internal.golangdotorg.x.net.idna.Idna__adapt._adapt((_i - _oldI : go.GoInt32), _x, _oldI == ((0 : go.GoInt32)));
            _n = (_n + ((_i / _x : go.GoInt32)) : go.GoInt32);
            _i = (_i % (_x) : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L89"
            if (((_n < (0 : go.GoInt32) : Bool) || (_n > (1114111 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L90"
                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _internal.golangdotorg.x.net.idna.Idna__punyerror._punyError(_encoded?.__copy__()) };
            };
            _output = (_output.__append__((0 : go.GoInt32)) : go.Slice<go.GoInt32>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L93"
            (_output.__slice__((_i + (1 : go.GoInt32) : go.GoInt32)) : go.Slice<go.GoInt32>).__copyTo__((_output.__slice__(_i) : go.Slice<go.GoInt32>));
            _output[(_i : go.GoInt)] = _n;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L95"
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L97"
        return { _0 : (_output : go.GoString)?.__copy__(), _1 : (null : go.Error) };
    }
