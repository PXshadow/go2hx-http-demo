package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function unquoteChar(_s:go.GoString, _quote:go.GoUInt8):{ var _0 : go.GoInt32; var _1 : Bool; var _2 : go.GoString; var _3 : go.Error; } {
        var _value = (0 : go.GoInt32), _multibyte = false, _tail = ("" : go.GoString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L264"
        if ((_s.length) == ((0 : go.GoInt))) {
            _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L266"
            return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L268"
        {
            var _c = (_s[(0 : go.GoInt)] : go.GoUInt8);
            if (((_c == _quote) && (((_quote == (39 : go.GoUInt8)) || (_quote == (34 : go.GoUInt8)) : Bool)) : Bool)) {
                _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L271"
                return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
            } else if ((_c >= (128 : go.GoUInt8) : Bool)) {
                var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString(_s?.__copy__()), _r:go.GoInt32 = __tmp__._0, _size:go.GoInt = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L274"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; var _2 : go.GoString; var _3 : go.Error; } = { _0 : _r, _1 : true, _2 : (_s.__slice__(_size) : go.GoString)?.__copy__(), _3 : (null : go.Error) };
                    _value = __tmp__._0;
                    _multibyte = __tmp__._1;
                    _tail = __tmp__._2;
                    _err = __tmp__._3;
                    __tmp__;
                };
            } else if (_c != ((92 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L276"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt32; var _1 : Bool; var _2 : go.GoString; var _3 : go.Error; } = { _0 : (_s[(0 : go.GoInt)] : go.GoInt32), _1 : false, _2 : (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), _3 : (null : go.Error) };
                    _value = __tmp__._0;
                    _multibyte = __tmp__._1;
                    _tail = __tmp__._2;
                    _err = __tmp__._3;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L280"
        if (((_s.length) <= (1 : go.GoInt) : Bool)) {
            _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L282"
            return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
        };
        var _c = (_s[(1 : go.GoInt)] : go.GoUInt8);
        _s = (_s.__slice__((2 : go.GoInt)) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L287"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _c;
                    if (__value__ == ((97 : go.GoUInt8))) {
                        _value = (7 : go.GoInt32);
                        break;
                    } else if (__value__ == ((98 : go.GoUInt8))) {
                        _value = (8 : go.GoInt32);
                        break;
                    } else if (__value__ == ((102 : go.GoUInt8))) {
                        _value = (12 : go.GoInt32);
                        break;
                    } else if (__value__ == ((110 : go.GoUInt8))) {
                        _value = (10 : go.GoInt32);
                        break;
                    } else if (__value__ == ((114 : go.GoUInt8))) {
                        _value = (13 : go.GoInt32);
                        break;
                    } else if (__value__ == ((116 : go.GoUInt8))) {
                        _value = (9 : go.GoInt32);
                        break;
                    } else if (__value__ == ((118 : go.GoUInt8))) {
                        _value = (11 : go.GoInt32);
                        break;
                    } else if (__value__ == ((120 : go.GoUInt8)) || __value__ == ((117 : go.GoUInt8)) || __value__ == ((85 : go.GoUInt8))) {
                        var _n = (0 : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L304"
                        {
                            final __value__ = _c;
                            if (__value__ == ((120 : go.GoUInt8))) {
                                _n = (2 : go.GoInt);
                            } else if (__value__ == ((117 : go.GoUInt8))) {
                                _n = (4 : go.GoInt);
                            } else if (__value__ == ((85 : go.GoUInt8))) {
                                _n = (8 : go.GoInt);
                            };
                        };
                        var _v:go.GoInt32 = (0 : go.GoInt32);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L313"
                        if (((_s.length) < _n : Bool)) {
                            _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L315"
                            return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L317"
                        {
                            var _j = (0 : go.GoInt);
                            while ((_j < _n : Bool)) {
                                var __tmp__ = go._internal.strconv.Strconv__unhex._unhex(_s[(_j : go.GoInt)]), _x:go.GoInt32 = __tmp__._0, _ok:Bool = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L319"
                                if (!_ok) {
                                    _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L321"
                                    return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
                                };
_v = ((_v << (4i64 : go.GoUInt64) : go.GoInt32) | _x : go.GoInt32);
                                _j++;
                            };
                        };
                        _s = (_s.__slice__(_n) : go.GoString)?.__copy__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L326"
                        if (_c == ((120 : go.GoUInt8))) {
                            _value = _v;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L329"
                            break;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L331"
                        if (!go._internal.unicode.utf8.Utf8_validrune.validRune(_v)) {
                            _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L333"
                            return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
                        };
                        _value = _v;
                        _multibyte = true;
                        break;
                    } else if (__value__ == ((48 : go.GoUInt8)) || __value__ == ((49 : go.GoUInt8)) || __value__ == ((50 : go.GoUInt8)) || __value__ == ((51 : go.GoUInt8)) || __value__ == ((52 : go.GoUInt8)) || __value__ == ((53 : go.GoUInt8)) || __value__ == ((54 : go.GoUInt8)) || __value__ == ((55 : go.GoUInt8))) {
                        var _v = ((_c : go.GoInt32) - (48 : go.GoInt32) : go.GoInt32);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L339"
                        if (((_s.length) < (2 : go.GoInt) : Bool)) {
                            _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L341"
                            return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L343"
                        {
                            var _j = (0 : go.GoInt);
                            while ((_j < (2 : go.GoInt) : Bool)) {
                                var _x = ((_s[(_j : go.GoInt)] : go.GoInt32) - (48 : go.GoInt32) : go.GoInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L345"
                                if (((_x < (0 : go.GoInt32) : Bool) || (_x > (7 : go.GoInt32) : Bool) : Bool)) {
                                    _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L347"
                                    return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
                                };
_v = (((_v << (3i64 : go.GoUInt64) : go.GoInt32)) | _x : go.GoInt32);
                                _j++;
                            };
                        };
                        _s = (_s.__slice__((2 : go.GoInt)) : go.GoString)?.__copy__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L352"
                        if ((_v > (255 : go.GoInt32) : Bool)) {
                            _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L354"
                            return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
                        };
                        _value = _v;
                        break;
                    } else if (__value__ == ((92 : go.GoUInt8))) {
                        _value = (92 : go.GoInt32);
                        break;
                    } else if (__value__ == ((39 : go.GoUInt8)) || __value__ == ((34 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L360"
                        if (_c != (_quote)) {
                            _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L362"
                            return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
                        };
                        _value = (_c : go.GoInt32);
                        break;
                    } else {
                        _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L367"
                        return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
                    };
                };
                break;
            };
        };
        _tail = _s?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L370"
        return { _0 : _value, _1 : _multibyte, _2 : _tail, _3 : _err };
    }
