package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function parseUint(_s:go.GoString, _base:go.GoInt, _bitSize:go.GoInt):{ var _0 : go.GoUInt64; var _1 : go.Error; } {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L81"
        if (_s == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L82"
            return { _0 : (0i64 : go.GoUInt64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseUint" : go.GoString), _s?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
        };
        var _base0 = (_base == ((0 : go.GoInt)) : Bool);
        var _s0 = (_s?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L88"
        if ((((2 : go.GoInt) <= _base : Bool) && (_base <= (36 : go.GoInt) : Bool) : Bool)) {} else if (_base == ((0 : go.GoInt))) {
            _base = (10 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L95"
            if (_s[(0 : go.GoInt)] == ((48 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L96"
                if ((((_s.length) >= (3 : go.GoInt) : Bool) && (go._internal.strconv.Strconv__lower._lower(_s[(1 : go.GoInt)]) == (98 : go.GoUInt8)) : Bool)) {
                    _base = (2 : go.GoInt);
                    _s = (_s.__slice__((2 : go.GoInt)) : go.GoString)?.__copy__();
                } else if ((((_s.length) >= (3 : go.GoInt) : Bool) && (go._internal.strconv.Strconv__lower._lower(_s[(1 : go.GoInt)]) == (111 : go.GoUInt8)) : Bool)) {
                    _base = (8 : go.GoInt);
                    _s = (_s.__slice__((2 : go.GoInt)) : go.GoString)?.__copy__();
                } else if ((((_s.length) >= (3 : go.GoInt) : Bool) && (go._internal.strconv.Strconv__lower._lower(_s[(1 : go.GoInt)]) == (120 : go.GoUInt8)) : Bool)) {
                    _base = (16 : go.GoInt);
                    _s = (_s.__slice__((2 : go.GoInt)) : go.GoString)?.__copy__();
                } else {
                    _base = (8 : go.GoInt);
                    _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L113"
            return { _0 : (0i64 : go.GoUInt64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__baseerror._baseError(("ParseUint" : go.GoString), _s0?.__copy__(), _base), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L116"
        if (_bitSize == ((0 : go.GoInt))) {
            _bitSize = (32 : go.GoInt);
        } else if (((_bitSize < (0 : go.GoInt) : Bool) || (_bitSize > (64 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L119"
            return { _0 : (0i64 : go.GoUInt64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__bitsizeerror._bitSizeError(("ParseUint" : go.GoString), _s0?.__copy__(), _bitSize), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
        };
        var _cutoff:go.GoUInt64 = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L125"
        {
            final __value__ = _base;
            if (__value__ == ((10 : go.GoInt))) {
                _cutoff = (1844674407370955162i64 : go.GoUInt64);
            } else if (__value__ == ((16 : go.GoInt))) {
                _cutoff = (1152921504606846976i64 : go.GoUInt64);
            } else {
                _cutoff = (((-1i64 : go.GoUInt64) / (_base : go.GoUInt64) : go.GoUInt64) + (1i64 : go.GoUInt64) : go.GoUInt64);
            };
        };
        var _maxVal = (((1i64 : go.GoUInt64) << (_bitSize : go.GoUInt) : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64);
        var _underscores = (false : Bool);
        var _n:go.GoUInt64 = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L138"
        if ((_s : go.Slice<go.GoUInt8>) != null) for (__0 => _c in (_s : go.Slice<go.GoUInt8>)) {
            var _d:go.GoUInt8 = (0 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L140"
            if (((_c == (95 : go.GoUInt8)) && _base0 : Bool)) {
                _underscores = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L143"
                continue;
            } else if ((((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool)) {
                _d = (_c - (48 : go.GoUInt8) : go.GoUInt8);
            } else if ((((97 : go.GoUInt8) <= go._internal.strconv.Strconv__lower._lower(_c) : Bool) && (go._internal.strconv.Strconv__lower._lower(_c) <= (122 : go.GoUInt8) : Bool) : Bool)) {
                _d = ((go._internal.strconv.Strconv__lower._lower(_c) - (97 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L149"
                return { _0 : (0i64 : go.GoUInt64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseUint" : go.GoString), _s0?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L152"
            if ((_d >= (_base : go.GoUInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L153"
                return { _0 : (0i64 : go.GoUInt64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseUint" : go.GoString), _s0?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L156"
            if ((_n >= _cutoff : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L158"
                return { _0 : _maxVal, _1 : go.Go.asInterface(go._internal.strconv.Strconv__rangeerror._rangeError(("ParseUint" : go.GoString), _s0?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
            };
            _n = (_n * ((_base : go.GoUInt64)) : go.GoUInt64);
            var _n1 = (_n + (_d : go.GoUInt64) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L163"
            if (((_n1 < _n : Bool) || (_n1 > _maxVal : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L165"
                return { _0 : _maxVal, _1 : go.Go.asInterface(go._internal.strconv.Strconv__rangeerror._rangeError(("ParseUint" : go.GoString), _s0?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
            };
            _n = _n1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L170"
        if ((_underscores && !go._internal.strconv.Strconv__underscoreok._underscoreOK(_s0?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L171"
            return { _0 : (0i64 : go.GoUInt64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseUint" : go.GoString), _s0?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L174"
        return { _0 : _n, _1 : (null : go.Error) };
    }
