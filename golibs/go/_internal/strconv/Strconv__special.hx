package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _special(_s:go.GoString):{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : Bool; } {
        var _f = (0 : go.GoFloat64), _n = (0 : go.GoInt), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L43"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L44"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : (0 : go.GoInt), _2 : false };
                _f = __tmp__._0;
                _n = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        var _sign = (1 : go.GoInt);
        var _nsign = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L48"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _s[(0 : go.GoInt)];
                    if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == ((43 : go.GoUInt8)) || __value__ == ((45 : go.GoUInt8))))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L50"
                        if (_s[(0 : go.GoInt)] == ((45 : go.GoUInt8))) {
                            _sign = (-1 : go.GoInt);
                        };
                        _nsign = (1 : go.GoInt);
                        _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L55"
                        @:fallthrough {
                            __switchIndex__ = 1;
                            __run__ = true;
                            continue;
                        };
                        break;
                    } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == ((105 : go.GoUInt8)) || __value__ == ((73 : go.GoUInt8))))) {
                        var _n = (go._internal.strconv.Strconv__commonprefixlenignorecase._commonPrefixLenIgnoreCase(_s?.__copy__(), ("infinity" : go.GoString)) : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L60"
                        if ((((3 : go.GoInt) < _n : Bool) && (_n < (8 : go.GoInt) : Bool) : Bool)) {
                            _n = (3 : go.GoInt);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L63"
                        if (((_n == (3 : go.GoInt)) || (_n == (8 : go.GoInt)) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L64"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : Bool; } = { _0 : go._internal.math.Math_inf.inf(_sign), _1 : (_nsign + _n : go.GoInt), _2 : true };
                                _f = __tmp__._0;
                                _n = __tmp__._1;
                                _ok = __tmp__._2;
                                __tmp__;
                            };
                        };
                        break;
                        break;
                    } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == ((110 : go.GoUInt8)) || __value__ == ((78 : go.GoUInt8))))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L67"
                        if (go._internal.strconv.Strconv__commonprefixlenignorecase._commonPrefixLenIgnoreCase(_s?.__copy__(), ("nan" : go.GoString)) == ((3 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L68"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : Bool; } = { _0 : go._internal.math.Math_nan.naN(), _1 : (3 : go.GoInt), _2 : true };
                                _f = __tmp__._0;
                                _n = __tmp__._1;
                                _ok = __tmp__._2;
                                __tmp__;
                            };
                        };
                        break;
                        break;
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L71"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : (0 : go.GoInt), _2 : false };
            _f = __tmp__._0;
            _n = __tmp__._1;
            _ok = __tmp__._2;
            __tmp__;
        };
    }
