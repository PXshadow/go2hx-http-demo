package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _appendEscapedRune(_buf:go.Slice<go.GoUInt8>, _r:go.GoInt32, _quote:go.GoUInt8, aSCIIonly:Bool, _graphicOnly:Bool):go.Slice<go.GoUInt8> {
        var _runeTmp:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L70"
        if (((_r == (_quote : go.GoInt32)) || (_r == (92 : go.GoInt32)) : Bool)) {
            _buf = (_buf.__append__((92 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _buf = (_buf.__append__((_r : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L73"
            return _buf;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L75"
        if (aSCIIonly) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L76"
            if (((_r < (128 : go.GoInt32) : Bool) && go._internal.strconv.Strconv_isprint.isPrint(_r) : Bool)) {
                _buf = (_buf.__append__((_r : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L78"
                return _buf;
            };
        } else if ((go._internal.strconv.Strconv_isprint.isPrint(_r) || (_graphicOnly && go._internal.strconv.Strconv__isingraphiclist._isInGraphicList(_r) : Bool) : Bool)) {
            var _n = (go._internal.unicode.utf8.Utf8_encoderune.encodeRune((_runeTmp.__slice__(0) : go.Slice<go.GoUInt8>), _r) : go.GoInt);
            _buf = (_buf.__append__(...((_runeTmp.__slice__(0, _n) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L83"
            return _buf;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L85"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _r;
                    if (__value__ == ((7 : go.GoInt32))) {
                        _buf = (_buf.__append__(...((("\\a" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        break;
                    } else if (__value__ == ((8 : go.GoInt32))) {
                        _buf = (_buf.__append__(...((("\\b" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        break;
                    } else if (__value__ == ((12 : go.GoInt32))) {
                        _buf = (_buf.__append__(...((("\\f" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        break;
                    } else if (__value__ == ((10 : go.GoInt32))) {
                        _buf = (_buf.__append__(...((("\\n" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        break;
                    } else if (__value__ == ((13 : go.GoInt32))) {
                        _buf = (_buf.__append__(...((("\\r" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        break;
                    } else if (__value__ == ((9 : go.GoInt32))) {
                        _buf = (_buf.__append__(...((("\\t" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        break;
                    } else if (__value__ == ((11 : go.GoInt32))) {
                        _buf = (_buf.__append__(...((("\\v" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L101"
                        {
                            var __switchIndex__ = -1;
                            var __run__ = true;
                            while (__run__) {
                                __run__ = false;
                                if (__switchIndex__ == 0 || (__switchIndex__ == -1 && ((_r < (32 : go.GoInt32) : Bool) || (_r == (127 : go.GoInt32)) : Bool))) {
                                    _buf = (_buf.__append__(...((("\\x" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                                    _buf = (_buf.__append__(("0123456789abcdef" : go.GoString)[(((_r : go.GoUInt8) >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)]) : go.Slice<go.GoUInt8>);
                                    _buf = (_buf.__append__(("0123456789abcdef" : go.GoString)[(((_r : go.GoUInt8) & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]) : go.Slice<go.GoUInt8>);
                                    break;
                                    break;
                                } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && !go._internal.unicode.utf8.Utf8_validrune.validRune(_r))) {
                                    _r = (65533 : go.GoInt32);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L108"
                                    @:fallthrough {
                                        __switchIndex__ = 2;
                                        __run__ = true;
                                        continue;
                                    };
                                    break;
                                } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (_r < (65536 : go.GoInt32) : Bool))) {
                                    _buf = (_buf.__append__(...((("\\u" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L111"
                                    {
                                        var _s = (12 : go.GoInt);
                                        while ((_s >= (0 : go.GoInt) : Bool)) {
                                            _buf = (_buf.__append__(("0123456789abcdef" : go.GoString)[(((_r >> (_s : go.GoUInt) : go.GoInt32) & (15 : go.GoInt32) : go.GoInt32) : go.GoInt)]) : go.Slice<go.GoUInt8>);
                                            _s = (_s - ((4 : go.GoInt)) : go.GoInt);
                                        };
                                    };
                                    break;
                                    break;
                                } else {
                                    _buf = (_buf.__append__(...((("\\U" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L116"
                                    {
                                        var _s = (28 : go.GoInt);
                                        while ((_s >= (0 : go.GoInt) : Bool)) {
                                            _buf = (_buf.__append__(("0123456789abcdef" : go.GoString)[(((_r >> (_s : go.GoUInt) : go.GoInt32) & (15 : go.GoInt32) : go.GoInt32) : go.GoInt)]) : go.Slice<go.GoUInt8>);
                                            _s = (_s - ((4 : go.GoInt)) : go.GoInt);
                                        };
                                    };
                                    break;
                                };
                                break;
                            };
                        };
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L121"
        return _buf;
    }
