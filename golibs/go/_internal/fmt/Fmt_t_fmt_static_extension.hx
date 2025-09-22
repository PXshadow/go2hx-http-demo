package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
@:keep @:allow(go._internal.fmt.Fmt.T_fmt_asInterface) class T_fmt_static_extension {
    @:keep
    @:tdfield
    static public function _fmtFloat( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _v:go.GoFloat64, _size:go.GoInt, _verb:go.GoInt32, _prec:go.GoInt):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L493"
        if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._precPresent) {
            _prec = (@:checkr _f ?? throw "null pointer dereference")._prec;
        };
        var _num = go._internal.strconv.Strconv_appendfloat.appendFloat(((@:checkr _f ?? throw "null pointer dereference")._intbuf.__slice__(0, (1 : go.GoInt)) : go.Slice<go.GoUInt8>), _v, (_verb : go.GoUInt8), _prec, _size);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L498"
        if (((_num[(1 : go.GoInt)] == (45 : go.GoUInt8)) || (_num[(1 : go.GoInt)] == (43 : go.GoUInt8)) : Bool)) {
            _num = (_num.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        } else {
            _num[(0 : go.GoInt)] = (43 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L505"
        if ((((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._space && _num[(0 : go.GoInt)] == ((43 : go.GoUInt8)) : Bool) && !(@:checkr _f ?? throw "null pointer dereference")._fmtFlags._plus : Bool)) {
            _num[(0 : go.GoInt)] = (32 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L510"
        if (((_num[(1 : go.GoInt)] == (73 : go.GoUInt8)) || (_num[(1 : go.GoInt)] == (78 : go.GoUInt8)) : Bool)) {
            var _oldZero = ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero : Bool);
            (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L514"
            if (((_num[(1 : go.GoInt)] == ((78 : go.GoUInt8)) && !(@:checkr _f ?? throw "null pointer dereference")._fmtFlags._space : Bool) && !(@:checkr _f ?? throw "null pointer dereference")._fmtFlags._plus : Bool)) {
                _num = (_num.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L517"
            _f._pad(_num);
            (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero = _oldZero;
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L519"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L523"
        if (((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._sharp && (_verb != (98 : go.GoInt32)) : Bool)) {
            var _digits = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L525"
            {
                final __value__ = _verb;
                if (__value__ == ((118 : go.GoInt32)) || __value__ == ((103 : go.GoInt32)) || __value__ == ((71 : go.GoInt32)) || __value__ == ((120 : go.GoInt32))) {
                    _digits = _prec;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L529"
                    if (_digits == ((-1 : go.GoInt))) {
                        _digits = (6 : go.GoInt);
                    };
                };
            };
            var _tailBuf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(6, 6).__setNumber32__();
            var _tail = (_tailBuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
            var _hasDecimalPoint = (false : Bool);
            var _sawNonzeroDigit = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L542"
            {
                var _i = (1 : go.GoInt);
                while ((_i < (_num.length) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L543"
                    {
                        var __switchIndex__ = -1;
                        var __run__ = true;
                        while (__run__) {
                            __run__ = false;
                            {
                                final __value__ = _num[(_i : go.GoInt)];
                                if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == (46 : go.GoUInt8)))) {
                                    _hasDecimalPoint = true;
                                    break;
                                    break;
                                } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == ((112 : go.GoUInt8)) || __value__ == ((80 : go.GoUInt8))))) {
                                    _tail = (_tail.__append__(...((_num.__slice__(_i) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                                    _num = (_num.__slice__(0, _i) : go.Slice<go.GoUInt8>);
                                    break;
                                    break;
                                } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == ((101 : go.GoUInt8)) || __value__ == ((69 : go.GoUInt8))))) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L550"
                                    if (((_verb != (120 : go.GoInt32)) && (_verb != (88 : go.GoInt32)) : Bool)) {
                                        _tail = (_tail.__append__(...((_num.__slice__(_i) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                                        _num = (_num.__slice__(0, _i) : go.Slice<go.GoUInt8>);
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L553"
                                        break;
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L555"
                                    @:fallthrough {
                                        __switchIndex__ = 3;
                                        __run__ = true;
                                        continue;
                                    };
                                    break;
                                } else {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L557"
                                    if (_num[(_i : go.GoInt)] != ((48 : go.GoUInt8))) {
                                        _sawNonzeroDigit = true;
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L561"
                                    if (_sawNonzeroDigit) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L562"
                                        _digits--;
                                    };
                                    break;
                                };
                            };
                            break;
                        };
                    };
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L566"
            if (!_hasDecimalPoint) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L568"
                if (((_num.length == (2 : go.GoInt)) && (_num[(1 : go.GoInt)] == (48 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L569"
                    _digits--;
                };
                _num = (_num.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L573"
            while ((_digits > (0 : go.GoInt) : Bool)) {
                _num = (_num.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L575"
                _digits--;
            };
            _num = (_num.__append__(...(_tail : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L580"
        if (((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._plus || (_num[(0 : go.GoInt)] != (43 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L583"
            if ((((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero && (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._widPresent : Bool) && ((@:checkr _f ?? throw "null pointer dereference")._wid > (_num.length) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L584"
                (@:checkr _f ?? throw "null pointer dereference")._buf._writeByte(_num[(0 : go.GoInt)]);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L585"
                _f._writePadding(((@:checkr _f ?? throw "null pointer dereference")._wid - (_num.length) : go.GoInt));
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L586"
                (@:checkr _f ?? throw "null pointer dereference")._buf._write((_num.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L587"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L589"
            _f._pad(_num);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L590"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L593"
        _f._pad((_num.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>));
    }
    @:keep
    @:tdfield
    static public function _fmtQc( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _c:go.GoUInt64):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        var _r = (_c : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L478"
        if ((_c > (1114111i64 : go.GoUInt64) : Bool)) {
            _r = (65533 : go.GoInt32);
        };
        var _buf = ((@:checkr _f ?? throw "null pointer dereference")._intbuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L482"
        if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._plus) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L483"
            _f._pad(go._internal.strconv.Strconv_appendquoterunetoascii.appendQuoteRuneToASCII(_buf, _r));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L485"
            _f._pad(go._internal.strconv.Strconv_appendquoterune.appendQuoteRune(_buf, _r));
        };
    }
    @:keep
    @:tdfield
    static public function _fmtC( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _c:go.GoUInt64):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        var _r = (_c : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L467"
        if ((_c > (1114111i64 : go.GoUInt64) : Bool)) {
            _r = (65533 : go.GoInt32);
        };
        var _buf = ((@:checkr _f ?? throw "null pointer dereference")._intbuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L471"
        _f._pad(go._internal.unicode.utf8.Utf8_appendrune.appendRune(_buf, _r));
    }
    @:keep
    @:tdfield
    static public function _fmtQ( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _s:go.GoString):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        _s = _f._truncateString(_s?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L449"
        if (((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._sharp && go._internal.strconv.Strconv_canbackquote.canBackquote(_s?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L450"
            _f._padString(((("`" : go.GoString) + _s?.__copy__() : go.GoString) + ("`" : go.GoString)?.__copy__() : go.GoString)?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L451"
            return;
        };
        var _buf = ((@:checkr _f ?? throw "null pointer dereference")._intbuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L454"
        if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._plus) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L455"
            _f._pad(go._internal.strconv.Strconv_appendquotetoascii.appendQuoteToASCII(_buf, _s?.__copy__()));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L457"
            _f._pad(go._internal.strconv.Strconv_appendquote.appendQuote(_buf, _s?.__copy__()));
        };
    }
    @:keep
    @:tdfield
    static public function _fmtBx( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _b:go.Slice<go.GoUInt8>, _digits:go.GoString):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L441"
        _f._fmtSbx((go.Go.str() : go.GoString)?.__copy__(), _b, _digits?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _fmtSx( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _s:go.GoString, _digits:go.GoString):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L436"
        _f._fmtSbx(_s?.__copy__(), (null : go.Slice<go.GoUInt8>), _digits?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _fmtSbx( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _s:go.GoString, _b:go.Slice<go.GoUInt8>, _digits:go.GoString):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        var _length = (_b.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L371"
        if (_b == null) {
            _length = (_s.length);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L376"
        if (((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._precPresent && ((@:checkr _f ?? throw "null pointer dereference")._prec < _length : Bool) : Bool)) {
            _length = (@:checkr _f ?? throw "null pointer dereference")._prec;
        };
        var _width = ((2 : go.GoInt) * _length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L381"
        if ((_width > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L382"
            if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._space) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L384"
                if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._sharp) {
                    _width = (_width * ((2 : go.GoInt)) : go.GoInt);
                };
                _width = (_width + ((_length - (1 : go.GoInt) : go.GoInt)) : go.GoInt);
            } else if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._sharp) {
                _width = (_width + ((2 : go.GoInt)) : go.GoInt);
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L394"
            if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._widPresent) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L395"
                _f._writePadding((@:checkr _f ?? throw "null pointer dereference")._wid);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L397"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L400"
        if ((((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._widPresent && ((@:checkr _f ?? throw "null pointer dereference")._wid > _width : Bool) : Bool) && !(@:checkr _f ?? throw "null pointer dereference")._fmtFlags._minus : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L401"
            _f._writePadding(((@:checkr _f ?? throw "null pointer dereference")._wid - _width : go.GoInt));
        };
        var _buf = ((@:checkr _f ?? throw "null pointer dereference")._buf : go._internal.fmt.Fmt_t_buffer.T_buffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L405"
        if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._sharp) {
            _buf = (_buf.__append__((48 : go.GoUInt8), _digits[(16 : go.GoInt)]) : go._internal.fmt.Fmt_t_buffer.T_buffer);
        };
        var _c:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L410"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _length : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L411"
                if (((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._space && (_i > (0 : go.GoInt) : Bool) : Bool)) {
                    _buf = (_buf.__append__((32 : go.GoUInt8)) : go._internal.fmt.Fmt_t_buffer.T_buffer);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L414"
                    if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._sharp) {
                        _buf = (_buf.__append__((48 : go.GoUInt8), _digits[(16 : go.GoInt)]) : go._internal.fmt.Fmt_t_buffer.T_buffer);
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L419"
                if (_b != null) {
                    _c = _b[(_i : go.GoInt)];
                } else {
                    _c = _s[(_i : go.GoInt)];
                };
_buf = (_buf.__append__(_digits[((_c >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)], _digits[((_c & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]) : go._internal.fmt.Fmt_t_buffer.T_buffer);
                _i++;
            };
        };
        @:_1 ((@:checkr _f ?? throw "null pointer dereference")._buf : go._internal.fmt.Fmt_t_buffer.T_buffer).__setData__(_buf);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L429"
        if ((((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._widPresent && ((@:checkr _f ?? throw "null pointer dereference")._wid > _width : Bool) : Bool) && (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._minus : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L430"
            _f._writePadding(((@:checkr _f ?? throw "null pointer dereference")._wid - _width : go.GoInt));
        };
    }
    @:keep
    @:tdfield
    static public function _fmtBs( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _b:go.Slice<go.GoUInt8>):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        _b = _f._truncate(_b);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L365"
        _f._pad(_b);
    }
    @:keep
    @:tdfield
    static public function _fmtS( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _s:go.GoString):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        _s = _f._truncateString(_s?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L359"
        _f._padString(_s?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _truncate( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L339"
        if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._precPresent) {
            var _n = ((@:checkr _f ?? throw "null pointer dereference")._prec : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L341"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (_b.length) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L342"
                    _n--;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L343"
                    if ((_n < (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L344"
                        return (_b.__slice__(0, _i) : go.Slice<go.GoUInt8>);
                    };
                    var _wid = (1 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L347"
                    if ((_b[(_i : go.GoInt)] >= (128 : go.GoUInt8) : Bool)) {
                        {
                            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune((_b.__slice__(_i) : go.Slice<go.GoUInt8>));
                            _wid = @:tmpset0 __tmp__._1;
                        };
                    };
                    _i = (_i + (_wid) : go.GoInt);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L353"
        return _b;
    }
    @:keep
    @:tdfield
    static public function _truncateString( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _s:go.GoString):go.GoString {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L325"
        if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._precPresent) {
            var _n = ((@:checkr _f ?? throw "null pointer dereference")._prec : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L327"
            if (_s != null) for (_i => _ in _s) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L328"
                _n--;
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L329"
                if ((_n < (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L330"
                    return (_s.__slice__(0, _i) : go.GoString)?.__copy__();
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L334"
        return _s?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _fmtInteger( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _u:go.GoUInt64, _base:go.GoInt, _isSigned:Bool, _verb:go.GoInt32, _digits:go.GoString):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        var _negative = (_isSigned && ((_u : go.GoInt64) < (0i64 : go.GoInt64) : Bool) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L196"
        if (_negative) {
            _u = -_u;
        };
        var _buf = ((@:checkr _f ?? throw "null pointer dereference")._intbuf.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L203"
        if (((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._widPresent || (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._precPresent : Bool)) {
            var _width = (((3 : go.GoInt) + (@:checkr _f ?? throw "null pointer dereference")._wid : go.GoInt) + (@:checkr _f ?? throw "null pointer dereference")._prec : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L206"
            if ((_width > (_buf.length) : Bool)) {
                _buf = (new go.Slice<go.GoUInt8>((_width : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            };
        };
        var _prec = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L216"
        if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._precPresent) {
            _prec = (@:checkr _f ?? throw "null pointer dereference")._prec;
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L219"
            if (((_prec == (0 : go.GoInt)) && (_u == (0i64 : go.GoUInt64)) : Bool)) {
                var _oldZero = ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero : Bool);
                (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L222"
                _f._writePadding((@:checkr _f ?? throw "null pointer dereference")._wid);
                (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero = _oldZero;
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L224"
                return;
            };
        } else if (((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero && (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._widPresent : Bool)) {
            _prec = (@:checkr _f ?? throw "null pointer dereference")._wid;
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L228"
            if (((_negative || (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._plus : Bool) || (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._space : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L229"
                _prec--;
            };
        };
        var _i = (_buf.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L239"
        {
            final __value__ = _base;
            if (__value__ == ((10 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L241"
                while ((_u >= (10i64 : go.GoUInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L242"
                    _i--;
                    var _next = (_u / (10i64 : go.GoUInt64) : go.GoUInt64);
                    _buf[(_i : go.GoInt)] = ((((48i64 : go.GoUInt64) + _u : go.GoUInt64) - (_next * (10i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
                    _u = _next;
                };
            } else if (__value__ == ((16 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L248"
                while ((_u >= (16i64 : go.GoUInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L249"
                    _i--;
                    _buf[(_i : go.GoInt)] = _digits[((_u & (15i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt)];
                    _u = (_u >> ((4i64 : go.GoUInt64)) : go.GoUInt64);
                };
            } else if (__value__ == ((8 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L254"
                while ((_u >= (8i64 : go.GoUInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L255"
                    _i--;
                    _buf[(_i : go.GoInt)] = (((48i64 : go.GoUInt64) + (_u & (7i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
                    _u = (_u >> ((3i64 : go.GoUInt64)) : go.GoUInt64);
                };
            } else if (__value__ == ((2 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L260"
                while ((_u >= (2i64 : go.GoUInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L261"
                    _i--;
                    _buf[(_i : go.GoInt)] = (((48i64 : go.GoUInt64) + (_u & (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
                    _u = (_u >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L266"
                throw new go.AnyInterface(("fmt: unknown base; can\'t happen" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L268"
        _i--;
        _buf[(_i : go.GoInt)] = _digits[(_u : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L270"
        while (((_i > (0 : go.GoInt) : Bool) && (_prec > ((_buf.length) - _i : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L271"
            _i--;
            _buf[(_i : go.GoInt)] = (48 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L276"
        if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._sharp) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L277"
            {
                final __value__ = _base;
                if (__value__ == ((2 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L280"
                    _i--;
                    _buf[(_i : go.GoInt)] = (98 : go.GoUInt8);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L282"
                    _i--;
                    _buf[(_i : go.GoInt)] = (48 : go.GoUInt8);
                } else if (__value__ == ((8 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L285"
                    if (_buf[(_i : go.GoInt)] != ((48 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L286"
                        _i--;
                        _buf[(_i : go.GoInt)] = (48 : go.GoUInt8);
                    };
                } else if (__value__ == ((16 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L291"
                    _i--;
                    _buf[(_i : go.GoInt)] = _digits[(16 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L293"
                    _i--;
                    _buf[(_i : go.GoInt)] = (48 : go.GoUInt8);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L297"
        if (_verb == ((79 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L298"
            _i--;
            _buf[(_i : go.GoInt)] = (111 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L300"
            _i--;
            _buf[(_i : go.GoInt)] = (48 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L304"
        if (_negative) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L305"
            _i--;
            _buf[(_i : go.GoInt)] = (45 : go.GoUInt8);
        } else if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._plus) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L308"
            _i--;
            _buf[(_i : go.GoInt)] = (43 : go.GoUInt8);
        } else if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._space) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L311"
            _i--;
            _buf[(_i : go.GoInt)] = (32 : go.GoUInt8);
        };
        var _oldZero = ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero : Bool);
        (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L319"
        _f._pad((_buf.__slice__(_i) : go.Slice<go.GoUInt8>));
        (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero = _oldZero;
    }
    @:keep
    @:tdfield
    static public function _fmtUnicode( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _u:go.GoUInt64):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        var _buf = ((@:checkr _f ?? throw "null pointer dereference")._intbuf.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _prec = (4 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L142"
        if (((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._precPresent && ((@:checkr _f ?? throw "null pointer dereference")._prec > (4 : go.GoInt) : Bool) : Bool)) {
            _prec = (@:checkr _f ?? throw "null pointer dereference")._prec;
            var _width = (((((2 : go.GoInt) + _prec : go.GoInt) + (2 : go.GoInt) : go.GoInt) + (4 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L146"
            if ((_width > (_buf.length) : Bool)) {
                _buf = (new go.Slice<go.GoUInt8>((_width : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            };
        };
        var _i = (_buf.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L155"
        if ((((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._sharp && (_u <= (1114111i64 : go.GoUInt64) : Bool) : Bool) && go._internal.strconv.Strconv_isprint.isPrint((_u : go.GoInt32)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L156"
            _i--;
            _buf[(_i : go.GoInt)] = (39 : go.GoUInt8);
            _i = (_i - (go._internal.unicode.utf8.Utf8_runelen.runeLen((_u : go.GoInt32))) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L159"
            go._internal.unicode.utf8.Utf8_encoderune.encodeRune((_buf.__slice__(_i) : go.Slice<go.GoUInt8>), (_u : go.GoInt32));
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L160"
            _i--;
            _buf[(_i : go.GoInt)] = (39 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L162"
            _i--;
            _buf[(_i : go.GoInt)] = (32 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L166"
        while ((_u >= (16i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L167"
            _i--;
            _buf[(_i : go.GoInt)] = ("0123456789ABCDEFX" : go.GoString)[((_u & (15i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt)];
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L169"
            _prec--;
            _u = (_u >> ((4i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L172"
        _i--;
        _buf[(_i : go.GoInt)] = ("0123456789ABCDEFX" : go.GoString)[(_u : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L174"
        _prec--;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L176"
        while ((_prec > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L177"
            _i--;
            _buf[(_i : go.GoInt)] = (48 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L179"
            _prec--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L182"
        _i--;
        _buf[(_i : go.GoInt)] = (43 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L184"
        _i--;
        _buf[(_i : go.GoInt)] = (85 : go.GoUInt8);
        var _oldZero = ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero : Bool);
        (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L189"
        _f._pad((_buf.__slice__(_i) : go.Slice<go.GoUInt8>));
        (@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero = _oldZero;
    }
    @:keep
    @:tdfield
    static public function _fmtBoolean( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _v:Bool):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L127"
        if (_v) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L128"
            _f._padString(("true" : go.GoString));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L130"
            _f._padString(("false" : go.GoString));
        };
    }
    @:keep
    @:tdfield
    static public function _padString( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _s:go.GoString):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L109"
        if ((!(@:checkr _f ?? throw "null pointer dereference")._fmtFlags._widPresent || ((@:checkr _f ?? throw "null pointer dereference")._wid == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L110"
            (@:checkr _f ?? throw "null pointer dereference")._buf._writeString(_s?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L111"
            return;
        };
        var _width = ((@:checkr _f ?? throw "null pointer dereference")._wid - go._internal.unicode.utf8.Utf8_runecountinstring.runeCountInString(_s?.__copy__()) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L114"
        if (!(@:checkr _f ?? throw "null pointer dereference")._fmtFlags._minus) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L116"
            _f._writePadding(_width);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L117"
            (@:checkr _f ?? throw "null pointer dereference")._buf._writeString(_s?.__copy__());
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L120"
            (@:checkr _f ?? throw "null pointer dereference")._buf._writeString(_s?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L121"
            _f._writePadding(_width);
        };
    }
    @:keep
    @:tdfield
    static public function _pad( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _b:go.Slice<go.GoUInt8>):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L91"
        if ((!(@:checkr _f ?? throw "null pointer dereference")._fmtFlags._widPresent || ((@:checkr _f ?? throw "null pointer dereference")._wid == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L92"
            (@:checkr _f ?? throw "null pointer dereference")._buf._write(_b);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L93"
            return;
        };
        var _width = ((@:checkr _f ?? throw "null pointer dereference")._wid - go._internal.unicode.utf8.Utf8_runecount.runeCount(_b) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L96"
        if (!(@:checkr _f ?? throw "null pointer dereference")._fmtFlags._minus) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L98"
            _f._writePadding(_width);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L99"
            (@:checkr _f ?? throw "null pointer dereference")._buf._write(_b);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L102"
            (@:checkr _f ?? throw "null pointer dereference")._buf._write(_b);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L103"
            _f._writePadding(_width);
        };
    }
    @:keep
    @:tdfield
    static public function _writePadding( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _n:go.GoInt):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L65"
        if ((_n <= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L66"
            return;
        };
        var _buf = ((@:checkr _f ?? throw "null pointer dereference")._buf : go._internal.fmt.Fmt_t_buffer.T_buffer);
        var _oldLen = (_buf.length : go.GoInt);
        var _newLen = (_oldLen + _n : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L72"
        if ((_newLen > _buf.capacity : Bool)) {
            _buf = (new go.Slice<go.GoUInt8>(((_buf.capacity * (2 : go.GoInt) : go.GoInt) + _n : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.fmt.Fmt_t_buffer.T_buffer);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L74"
            _buf.__copyTo__(((@:checkr _f ?? throw "null pointer dereference")._buf : go._internal.fmt.Fmt_t_buffer.T_buffer));
        };
        var _padByte = ((32 : go.GoUInt8) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L78"
        if ((@:checkr _f ?? throw "null pointer dereference")._fmtFlags._zero) {
            _padByte = (48 : go.GoUInt8);
        };
        var _padding = (_buf.__slice__(_oldLen, _newLen) : go._internal.fmt.Fmt_t_buffer.T_buffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L83"
        if (_padding != null) for (_i => _ in _padding) {
            _padding[(_i : go.GoInt)] = _padByte;
        };
        @:_1 ((@:checkr _f ?? throw "null pointer dereference")._buf : go._internal.fmt.Fmt_t_buffer.T_buffer).__setData__((_buf.__slice__(0, _newLen) : go._internal.fmt.Fmt_t_buffer.T_buffer));
    }
    @:keep
    @:tdfield
    static public function _init( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>, _buf:go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer>):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        (@:checkr _f ?? throw "null pointer dereference")._buf = _buf;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/format.go#L60"
        _f._clearflags();
    }
    @:keep
    @:tdfield
    static public function _clearflags( _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt>):Void {
        @:recv var _f:go.Ref<go._internal.fmt.Fmt_t_fmt.T_fmt> = _f;
        (@:checkr _f ?? throw "null pointer dereference")._fmtFlags = (new go._internal.fmt.Fmt_t_fmtflags.T_fmtFlags() : go._internal.fmt.Fmt_t_fmtflags.T_fmtFlags);
    }
}
