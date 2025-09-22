package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function parseComplex(_s:go.GoString, _bitSize:go.GoInt):{ var _0 : go.GoComplex128; var _1 : go.Error; } {
        var _size = (64 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L44"
        if (_bitSize == ((64 : go.GoInt))) {
            _size = (32 : go.GoInt);
        };
        var _orig = (_s?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L51"
        if (((((_s.length) >= (2 : go.GoInt) : Bool) && _s[(0 : go.GoInt)] == ((40 : go.GoUInt8)) : Bool) && (_s[((_s.length) - (1 : go.GoInt) : go.GoInt)] == (41 : go.GoUInt8)) : Bool)) {
            _s = (_s.__slice__((1 : go.GoInt), ((_s.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        var _pending:go.Error = (null : go.Error);
        var __tmp__ = go._internal.strconv.Strconv__parsefloatprefix._parseFloatPrefix(_s?.__copy__(), _size), _re:go.GoFloat64 = __tmp__._0, _n:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L59"
        if (_err != null) {
            {
                var __tmp__ = go._internal.strconv.Strconv__converr._convErr(_err, _orig?.__copy__());
                _err = @:tmpset0 __tmp__._0;
                _pending = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L61"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L62"
                return { _0 : new go.GoComplex128(0f64, 0f64), _1 : _err };
            };
        };
        _s = (_s.__slice__(_n) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L68"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L69"
            return { _0 : new go.GoComplex128(_re, (0 : go.GoFloat64)), _1 : _pending };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L73"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _s[(0 : go.GoInt)];
                    if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == (43 : go.GoUInt8)))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L77"
                        if ((((_s.length) > (1 : go.GoInt) : Bool) && (_s[(1 : go.GoInt)] != (43 : go.GoUInt8)) : Bool)) {
                            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                        };
                        break;
                        break;
                    } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (45 : go.GoUInt8)))) {
                        break;
                    } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == (105 : go.GoUInt8)))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L84"
                        if ((_s.length) == ((1 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L85"
                            return { _0 : new go.GoComplex128((0 : go.GoFloat64), _re), _1 : _pending };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L87"
                        @:fallthrough {
                            __switchIndex__ = 3;
                            __run__ = true;
                            continue;
                        };
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L89"
                        return { _0 : new go.GoComplex128(0f64, 0f64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseComplex" : go.GoString), _orig?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                        break;
                    };
                };
                break;
            };
        };
        var __tmp__ = go._internal.strconv.Strconv__parsefloatprefix._parseFloatPrefix(_s?.__copy__(), _size), _im:go.GoFloat64 = __tmp__._0, _n:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L94"
        if (_err != null) {
            {
                var __tmp__ = go._internal.strconv.Strconv__converr._convErr(_err, _orig?.__copy__());
                _err = @:tmpset0 __tmp__._0;
                _pending = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L96"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L97"
                return { _0 : new go.GoComplex128(0f64, 0f64), _1 : _err };
            };
        };
        _s = (_s.__slice__(_n) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L101"
        if (_s != (("i" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L102"
            return { _0 : new go.GoComplex128(0f64, 0f64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseComplex" : go.GoString), _orig?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L104"
        return { _0 : new go.GoComplex128(_re, _im), _1 : _pending };
    }
