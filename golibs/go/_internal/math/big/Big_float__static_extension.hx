package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
@:keep @:allow(go._internal.math.big.Big.Float__asInterface) class Float__static_extension {
    @:keep
    @:tdfield
    static public function _sqrtInverse( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>):Void {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        var _u = go._internal.math.big.Big__newfloat._newFloat((@:checkr _z ?? throw "null pointer dereference")._prec);
        var _v = go._internal.math.big.Big__newfloat._newFloat((@:checkr _z ?? throw "null pointer dereference")._prec);
        var _three = go._internal.math.big.Big__three._three();
        var _ng = function(_t:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> {
            (@:checkr _u ?? throw "null pointer dereference")._prec = (@:checkr _t ?? throw "null pointer dereference")._prec;
            (@:checkr _v ?? throw "null pointer dereference")._prec = (@:checkr _t ?? throw "null pointer dereference")._prec;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L102"
            _u.mul(_t, _t);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L103"
            _u.mul(_x, _u);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L104"
            _v.sub(_three, _u);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L105"
            _u.mul(_t, _v);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L106"
            (@:checkr _u ?? throw "null pointer dereference")._exp--;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L107"
            return _t.set(_u);
        };
        var __tmp__ = _x.float64(), _xf:go.GoFloat64 = __tmp__._0, __7:go._internal.math.big.Big_accuracy.Accuracy = __tmp__._1;
        var _sqi = go._internal.math.big.Big__newfloat._newFloat((@:checkr _z ?? throw "null pointer dereference")._prec);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L112"
        _sqi.setFloat64(((1 : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_xf) : go.GoFloat64));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L113"
        {
            var _prec = ((@:checkr _z ?? throw "null pointer dereference")._prec + (32u32 : go.GoUInt32) : go.GoUInt32);
            while (((@:checkr _sqi ?? throw "null pointer dereference")._prec < _prec : Bool)) {
                (@:checkr _sqi ?? throw "null pointer dereference")._prec = ((@:checkr _sqi ?? throw "null pointer dereference")._prec * ((2u32 : go.GoUInt32)) : go.GoUInt32);
                _sqi = _ng(_sqi);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L120"
        _z.mul(_x, _sqi);
    }
    @:keep
    @:tdfield
    static public function sqrt( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L34"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L35"
            _x._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L38"
        if ((@:checkr _z ?? throw "null pointer dereference")._prec == ((0u32 : go.GoUInt32))) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = (@:checkr _x ?? throw "null pointer dereference")._prec;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L42"
        if (_x.sign() == ((-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L44"
            throw new go.AnyInterface(go.Go.asInterface((new go._internal.math.big.Big_errnan.ErrNaN(("square root of negative operand" : go.GoString)) : go._internal.math.big.Big_errnan.ErrNaN), _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L48"
        if ((@:checkr _x ?? throw "null pointer dereference")._form != ((1 : go._internal.math.big.Big_t_form.T_form))) {
            (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
            (@:checkr _z ?? throw "null pointer dereference")._form = (@:checkr _x ?? throw "null pointer dereference")._form;
            (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L52"
            return _z;
        };
        var _prec = ((@:checkr _z ?? throw "null pointer dereference")._prec : go.GoUInt32);
        var _b = (_x.mantExp(_z) : go.GoInt);
        (@:checkr _z ?? throw "null pointer dereference")._prec = _prec;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L66"
        {
            final __value__ = (_b % (2 : go.GoInt) : go.GoInt);
            if (__value__ == ((0 : go.GoInt))) {} else if (__value__ == ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L70"
                (@:checkr _z ?? throw "null pointer dereference")._exp++;
            } else if (__value__ == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L72"
                (@:checkr _z ?? throw "null pointer dereference")._exp--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L78"
        _z._sqrtInverse(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/sqrt.go#L81"
        return _z.setMantExp(_z, (_b / (2 : go.GoInt) : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function format( _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _s:go._internal.fmt.Fmt_state.State, _format:go.GoInt32):Void {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        var __tmp__ = _s.precision(), _prec:go.GoInt = __tmp__._0, _hasPrec:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L467"
        if (!_hasPrec) {
            _prec = (6 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L471"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _format;
                    if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == ((101 : go.GoInt32)) || __value__ == ((69 : go.GoInt32)) || __value__ == ((102 : go.GoInt32)) || __value__ == ((98 : go.GoInt32)) || __value__ == ((112 : go.GoInt32)) || __value__ == ((120 : go.GoInt32))))) {
                        break;
                    } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (70 : go.GoInt32)))) {
                        _format = (102 : go.GoInt32);
                        break;
                        break;
                    } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == (118 : go.GoInt32)))) {
                        _format = (103 : go.GoInt32);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L480"
                        @:fallthrough {
                            __switchIndex__ = 3;
                            __run__ = true;
                            continue;
                        };
                        break;
                    } else if (__switchIndex__ == 3 || (__switchIndex__ == -1 && (__value__ == ((103 : go.GoInt32)) || __value__ == ((71 : go.GoInt32))))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L482"
                        if (!_hasPrec) {
                            _prec = (-1 : go.GoInt);
                        };
                        break;
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L486"
                        go._internal.fmt.Fmt_fprintf.fprintf(_s, ("%%!%c(*big.Float=%s)" : go.GoString), new go.AnyInterface(_format, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int32_kind))), new go.AnyInterface((_x.string() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L487"
                        return;
                        break;
                    };
                };
                break;
            };
        };
        var _buf:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        _buf = _x.append(_buf, (_format : go.GoUInt8), _prec);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L491"
        if ((_buf.length) == ((0 : go.GoInt))) {
            _buf = ((("?" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>);
        };
        var _sign:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L497"
        if (_buf[(0 : go.GoInt)] == ((45 : go.GoUInt8))) {
            _sign = ("-" : go.GoString);
            _buf = (_buf.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        } else if (_buf[(0 : go.GoInt)] == ((43 : go.GoUInt8))) {
            _sign = ("+" : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L504"
            if (_s.flag((32 : go.GoInt))) {
                _sign = (" " : go.GoString);
            };
            _buf = (_buf.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        } else if (_s.flag((43 : go.GoInt))) {
            _sign = ("+" : go.GoString);
        } else if (_s.flag((32 : go.GoInt))) {
            _sign = (" " : go.GoString);
        };
        var _padding:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L515"
        {
            var __tmp__ = _s.width(), _width:go.GoInt = __tmp__._0, _hasWidth:Bool = __tmp__._1;
            if ((_hasWidth && (_width > ((_sign.length) + (_buf.length) : go.GoInt) : Bool) : Bool)) {
                _padding = ((_width - (_sign.length) : go.GoInt) - (_buf.length) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L519"
        if ((_s.flag((48 : go.GoInt)) && !_x.isInf() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L522"
            go._internal.math.big.Big__writemultiple._writeMultiple(_s, _sign?.__copy__(), (1 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L523"
            go._internal.math.big.Big__writemultiple._writeMultiple(_s, ("0" : go.GoString), _padding);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L524"
            _s.write(_buf);
        } else if (_s.flag((45 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L527"
            go._internal.math.big.Big__writemultiple._writeMultiple(_s, _sign?.__copy__(), (1 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L528"
            _s.write(_buf);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L529"
            go._internal.math.big.Big__writemultiple._writeMultiple(_s, (" " : go.GoString), _padding);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L532"
            go._internal.math.big.Big__writemultiple._writeMultiple(_s, (" " : go.GoString), _padding);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L533"
            go._internal.math.big.Big__writemultiple._writeMultiple(_s, _sign?.__copy__(), (1 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L534"
            _s.write(_buf);
        };
    }
    @:keep
    @:tdfield
    static public function _fmtP( _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _buf:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L420"
        if ((@:checkr _x ?? throw "null pointer dereference")._form == ((0 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L421"
            return (_buf.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L424"
        if ((false && ((@:checkr _x ?? throw "null pointer dereference")._form != (1 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L425"
            throw new go.AnyInterface(("non-finite float" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _m = ((@:checkr _x ?? throw "null pointer dereference")._mant : go._internal.math.big.Big_t_nat.T_nat);
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L433"
        while (((_i < (_m.length) : Bool) && (_m[(_i : go.GoInt)] == (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L434"
            _i++;
        };
        _m = (_m.__slice__(_i) : go._internal.math.big.Big_t_nat.T_nat);
        _buf = (_buf.__append__(...((("0x." : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = (_buf.__append__(...(go._internal.bytes.Bytes_trimright.trimRight(_m._utoa((16 : go.GoInt)), ("0" : go.GoString)) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = (_buf.__append__((112 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L441"
        if (((@:checkr _x ?? throw "null pointer dereference")._exp >= (0 : go.GoInt32) : Bool)) {
            _buf = (_buf.__append__((43 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L444"
        return go._internal.strconv.Strconv_appendint.appendInt(_buf, ((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoInt64), (10 : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function _fmtX( _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _buf:go.Slice<go.GoUInt8>, _prec:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L353"
        if ((@:checkr _x ?? throw "null pointer dereference")._form == ((0 : go._internal.math.big.Big_t_form.T_form))) {
            _buf = (_buf.__append__(...((("0x0" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L355"
            if ((_prec > (0 : go.GoInt) : Bool)) {
                _buf = (_buf.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L357"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < _prec : Bool)) {
                        _buf = (_buf.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                        _i++;
                    };
                };
            };
            _buf = (_buf.__append__(...((("p+00" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L362"
            return _buf;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L365"
        if ((false && ((@:checkr _x ?? throw "null pointer dereference")._form != (1 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L366"
            throw new go.AnyInterface(("non-finite float" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _n:go.GoUInt = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L371"
        if ((_prec < (0 : go.GoInt) : Bool)) {
            _n = ((1u32 : go.GoUInt) + (((((_x.minPrec() - (1u32 : go.GoUInt) : go.GoUInt) + (3u32 : go.GoUInt) : go.GoUInt)) / (4u32 : go.GoUInt) : go.GoUInt) * (4u32 : go.GoUInt) : go.GoUInt) : go.GoUInt);
        } else {
            _n = ((1u32 : go.GoUInt) + ((4u32 : go.GoUInt) * (_prec : go.GoUInt) : go.GoUInt) : go.GoUInt);
        };
        _x = (go.Go.setRef(({} : go._internal.math.big.Big_float_.Float_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_float_dotfloat_.__type__godot_internaldotmathdotbigdotBig_float_dotFloat_ })) : go.Ref<go._internal.math.big.Big_float_.Float_>).setPrec(_n).setMode((@:checkr _x ?? throw "null pointer dereference")._mode).set(_x);
        var _m = ((@:checkr _x ?? throw "null pointer dereference")._mant : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L381"
        {
            var _w = (((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoUInt) * (32u32 : go.GoUInt) : go.GoUInt);
            if ((_w < _n : Bool)) {
                _m = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shl(_m, (_n - _w : go.GoUInt));
            } else if ((_w > _n : Bool)) {
                _m = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shr(_m, (_w - _n : go.GoUInt));
            };
        };
        var _exp64 = (((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoInt64) - (1i64 : go.GoInt64) : go.GoInt64);
        var _hm = _m._utoa((16 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L390"
        if ((false && (_hm[(0 : go.GoInt)] != (49 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L391"
            throw new go.AnyInterface((("incorrect mantissa: " : go.GoString) + (_hm : go.GoString)?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        _buf = (_buf.__append__(...((("0x1" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L394"
        if (((_hm.length) > (1 : go.GoInt) : Bool)) {
            _buf = (_buf.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _buf = (_buf.__append__(...((_hm.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        _buf = (_buf.__append__((112 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L400"
        if ((_exp64 >= (0i64 : go.GoInt64) : Bool)) {
            _buf = (_buf.__append__((43 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        } else {
            _exp64 = -_exp64;
            _buf = (_buf.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L407"
        if ((_exp64 < (10i64 : go.GoInt64) : Bool)) {
            _buf = (_buf.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L410"
        return go._internal.strconv.Strconv_appendint.appendInt(_buf, _exp64, (10 : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function _fmtB( _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _buf:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L319"
        if ((@:checkr _x ?? throw "null pointer dereference")._form == ((0 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L320"
            return (_buf.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L323"
        if ((false && ((@:checkr _x ?? throw "null pointer dereference")._form != (1 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L324"
            throw new go.AnyInterface(("non-finite float" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _m = ((@:checkr _x ?? throw "null pointer dereference")._mant : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L330"
        {
            var _w = (((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoUInt32) * (32u32 : go.GoUInt32) : go.GoUInt32);
            if ((_w < (@:checkr _x ?? throw "null pointer dereference")._prec : Bool)) {
                _m = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shl(_m, (((@:checkr _x ?? throw "null pointer dereference")._prec - _w : go.GoUInt32) : go.GoUInt));
            } else if ((_w > (@:checkr _x ?? throw "null pointer dereference")._prec : Bool)) {
                _m = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shr(_m, ((_w - (@:checkr _x ?? throw "null pointer dereference")._prec : go.GoUInt32) : go.GoUInt));
            };
        };
        _buf = (_buf.__append__(...(_m._utoa((10 : go.GoInt)) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _buf = (_buf.__append__((112 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        var _e = (((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoInt64) - ((@:checkr _x ?? throw "null pointer dereference")._prec : go.GoInt64) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L340"
        if ((_e >= (0i64 : go.GoInt64) : Bool)) {
            _buf = (_buf.__append__((43 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L343"
        return go._internal.strconv.Strconv_appendint.appendInt(_buf, _e, (10 : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function append( _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _buf:go.Slice<go.GoUInt8>, _fmt:go.GoUInt8, _prec:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L65"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            _buf = (_buf.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L70"
        if ((@:checkr _x ?? throw "null pointer dereference")._form == ((2 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L71"
            if (!(@:checkr _x ?? throw "null pointer dereference")._neg) {
                _buf = (_buf.__append__((43 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L74"
            return (_buf.__append__(...((("Inf" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L78"
        {
            final __value__ = _fmt;
            if (__value__ == ((98 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L80"
                return _x._fmtB(_buf);
            } else if (__value__ == ((112 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L82"
                return _x._fmtP(_buf);
            } else if (__value__ == ((120 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L84"
                return _x._fmtX(_buf, _prec);
            };
        };
        var _d:go._internal.math.big.Big_t_decimal.T_decimal = ({} : go._internal.math.big.Big_t_decimal.T_decimal);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L94"
        if ((@:checkr _x ?? throw "null pointer dereference")._form == ((1 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L96"
            _d._init((@:checkr _x ?? throw "null pointer dereference")._mant, (((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoInt) - (@:checkr _x ?? throw "null pointer dereference")._mant._bitLen() : go.GoInt));
        };
        var _shortest = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L101"
        if ((_prec < (0 : go.GoInt) : Bool)) {
            _shortest = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L103"
            go._internal.math.big.Big__roundshortest._roundShortest((go.Go.setRef(_d, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_t_decimaldott_decimal.__type__godot_internaldotmathdotbigdotBig_t_decimaldotT_decimal })) : go.Ref<go._internal.math.big.Big_t_decimal.T_decimal>), _x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L105"
            {
                final __value__ = _fmt;
                if (__value__ == ((101 : go.GoUInt8)) || __value__ == ((69 : go.GoUInt8))) {
                    _prec = ((_d._mant.length) - (1 : go.GoInt) : go.GoInt);
                } else if (__value__ == ((102 : go.GoUInt8))) {
                    _prec = go._internal.math.big.Big__max._max(((_d._mant.length) - _d._exp : go.GoInt), (0 : go.GoInt));
                } else if (__value__ == ((103 : go.GoUInt8)) || __value__ == ((71 : go.GoUInt8))) {
                    _prec = (_d._mant.length);
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L115"
            {
                final __value__ = _fmt;
                if (__value__ == ((101 : go.GoUInt8)) || __value__ == ((69 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L118"
                    _d._round(((1 : go.GoInt) + _prec : go.GoInt));
                } else if (__value__ == ((102 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L121"
                    _d._round((_d._exp + _prec : go.GoInt));
                } else if (__value__ == ((103 : go.GoUInt8)) || __value__ == ((71 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L123"
                    if (_prec == ((0 : go.GoInt))) {
                        _prec = (1 : go.GoInt);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L126"
                    _d._round(_prec);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L131"
        {
            final __value__ = _fmt;
            if (__value__ == ((101 : go.GoUInt8)) || __value__ == ((69 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L133"
                return go._internal.math.big.Big__fmte._fmtE(_buf, _fmt, _prec, _d?.__copy__());
            } else if (__value__ == ((102 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L135"
                return go._internal.math.big.Big__fmtf._fmtF(_buf, _prec, _d?.__copy__());
            } else if (__value__ == ((103 : go.GoUInt8)) || __value__ == ((71 : go.GoUInt8))) {
                var _eprec = (_prec : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L139"
                if (((_eprec > (_d._mant.length) : Bool) && ((_d._mant.length) >= _d._exp : Bool) : Bool)) {
                    _eprec = (_d._mant.length);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L146"
                if (_shortest) {
                    _eprec = (6 : go.GoInt);
                };
                var _exp = (_d._exp - (1 : go.GoInt) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L150"
                if (((_exp < (-4 : go.GoInt) : Bool) || (_exp >= _eprec : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L151"
                    if ((_prec > (_d._mant.length) : Bool)) {
                        _prec = (_d._mant.length);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L154"
                    return go._internal.math.big.Big__fmte._fmtE(_buf, ((_fmt + (101 : go.GoUInt8) : go.GoUInt8) - (103 : go.GoUInt8) : go.GoUInt8), (_prec - (1 : go.GoInt) : go.GoInt), _d?.__copy__());
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L156"
                if ((_prec > _d._exp : Bool)) {
                    _prec = (_d._mant.length);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L159"
                return go._internal.math.big.Big__fmtf._fmtF(_buf, go._internal.math.big.Big__max._max((_prec - _d._exp : go.GoInt), (0 : go.GoInt)), _d?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L163"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            _buf = (_buf.__slice__(0, ((_buf.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L166"
        return (_buf.__append__((37 : go.GoUInt8), _fmt) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function string( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoString {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L58"
        return _x.text((103 : go.GoUInt8), (10 : go.GoInt))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function text( _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _format:go.GoUInt8, _prec:go.GoInt):go.GoString {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        var _cap = (10 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L49"
        if ((_prec > (0 : go.GoInt) : Bool)) {
            _cap = (_cap + (_prec) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L52"
        return (_x.append((new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), _cap).__setNumber32__() : go.Slice<go.GoUInt8>), _format, _prec) : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function unmarshalText( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _text:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        var __tmp__ = _z.parse((_text : go.GoString)?.__copy__(), (0 : go.GoInt)), __7:go.Ref<go._internal.math.big.Big_float_.Float_> = __tmp__._0, __8:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L127"
        if (_err != null) {
            _err = go._internal.fmt.Fmt_errorf.errorf(("math/big: cannot unmarshal %q into a *big.Float (%v)" : go.GoString), new go.AnyInterface(_text, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))), ({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L130"
        return _err;
    }
    @:keep
    @:tdfield
    static public function marshalText( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        var _text = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L113"
        if (({
            final value = _x;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L114"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : ((("<nil>" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
                _text = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _buf:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L117"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : _x.append(_buf, (103 : go.GoUInt8), (-1 : go.GoInt)), _1 : (null : go.Error) };
            _text = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function gobDecode( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _buf:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L66"
        if ((_buf.length) == ((0 : go.GoInt))) {
            {
                var __tmp__ = (new go._internal.math.big.Big_float_.Float_() : go._internal.math.big.Big_float_.Float_);
                var x = (_z : go._internal.math.big.Big_float_.Float_);
                x._prec = __tmp__?._prec;
                x._mode = __tmp__?._mode;
                x._acc = __tmp__?._acc;
                x._form = __tmp__?._form;
                x._neg = __tmp__?._neg;
                x._mant = __tmp__?._mant;
                x._exp = __tmp__?._exp;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L69"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L71"
        if (((_buf.length) < (6 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L72"
            return go._internal.errors.Errors_new_.new_(("Float.GobDecode: buffer too small" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L75"
        if (_buf[(0 : go.GoInt)] != ((1 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L76"
            return go._internal.fmt.Fmt_errorf.errorf(("Float.GobDecode: encoding version %d not supported" : go.GoString), new go.AnyInterface(_buf[(0 : go.GoInt)], new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint8_kind))));
        };
        var _oldPrec = ((@:checkr _z ?? throw "null pointer dereference")._prec : go.GoUInt32);
        var _oldMode = ((@:checkr _z ?? throw "null pointer dereference")._mode : go._internal.math.big.Big_roundingmode.RoundingMode);
        var _b = (_buf[(1 : go.GoInt)] : go.GoUInt8);
        (@:checkr _z ?? throw "null pointer dereference")._mode = ((((_b >> (5i64 : go.GoUInt64) : go.GoUInt8)) & (7 : go.GoUInt8) : go.GoUInt8) : go._internal.math.big.Big_roundingmode.RoundingMode);
        (@:checkr _z ?? throw "null pointer dereference")._acc = (((((_b >> (3i64 : go.GoUInt64) : go.GoUInt8)) & (3 : go.GoUInt8) : go.GoUInt8) : go._internal.math.big.Big_accuracy.Accuracy) - (1 : go._internal.math.big.Big_accuracy.Accuracy) : go._internal.math.big.Big_accuracy.Accuracy);
        (@:checkr _z ?? throw "null pointer dereference")._form = ((((_b >> (1i64 : go.GoUInt64) : go.GoUInt8)) & (3 : go.GoUInt8) : go.GoUInt8) : go._internal.math.big.Big_t_form.T_form);
        (@:checkr _z ?? throw "null pointer dereference")._neg = (_b & (1 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
        (@:checkr _z ?? throw "null pointer dereference")._prec = go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_buf.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L89"
        if ((@:checkr _z ?? throw "null pointer dereference")._form == ((1 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L90"
            if (((_buf.length) < (10 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L91"
                return go._internal.errors.Errors_new_.new_(("Float.GobDecode: buffer too small for finite form float" : go.GoString));
            };
            (@:checkr _z ?? throw "null pointer dereference")._exp = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_buf.__slice__((6 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt32);
            (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._setBytes((_buf.__slice__((10 : go.GoInt)) : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L97"
        if (_oldPrec != ((0u32 : go.GoUInt32))) {
            (@:checkr _z ?? throw "null pointer dereference")._mode = _oldMode;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L99"
            _z.setPrec((_oldPrec : go.GoUInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L102"
        {
            var _msg = (_z._validate0()?.__copy__() : go.GoString);
            if (_msg != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L103"
                return go._internal.errors.Errors_new_.new_((("Float.GobDecode: " : go.GoString) + _msg?.__copy__() : go.GoString)?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L106"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function gobEncode( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L22"
        if (({
            final value = _x;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L23"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
        };
        var _sz = (6 : go.GoInt);
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L29"
        if ((@:checkr _x ?? throw "null pointer dereference")._form == ((1 : go._internal.math.big.Big_t_form.T_form))) {
            _n = (((((@:checkr _x ?? throw "null pointer dereference")._prec + (31u32 : go.GoUInt32) : go.GoUInt32)) / (32u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L37"
            if ((((@:checkr _x ?? throw "null pointer dereference")._mant.length) < _n : Bool)) {
                _n = ((@:checkr _x ?? throw "null pointer dereference")._mant.length);
            };
            _sz = (_sz + (((4 : go.GoInt) + (_n * (4 : go.GoInt) : go.GoInt) : go.GoInt)) : go.GoInt);
        };
        var _buf = (new go.Slice<go.GoUInt8>((_sz : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        _buf[(0 : go.GoInt)] = (1 : go.GoUInt8);
        var _b = ((((((@:checkr _x ?? throw "null pointer dereference")._mode & (7 : go._internal.math.big.Big_roundingmode.RoundingMode) : go._internal.math.big.Big_roundingmode.RoundingMode) : go.GoUInt8) << (5i64 : go.GoUInt64) : go.GoUInt8) | ((((((@:checkr _x ?? throw "null pointer dereference")._acc + (1 : go._internal.math.big.Big_accuracy.Accuracy) : go._internal.math.big.Big_accuracy.Accuracy)) & (3 : go._internal.math.big.Big_accuracy.Accuracy) : go._internal.math.big.Big_accuracy.Accuracy) : go.GoUInt8) << (3i64 : go.GoUInt64) : go.GoUInt8) : go.GoUInt8) | ((((@:checkr _x ?? throw "null pointer dereference")._form & (3 : go._internal.math.big.Big_t_form.T_form) : go._internal.math.big.Big_t_form.T_form) : go.GoUInt8) << (1i64 : go.GoUInt64) : go.GoUInt8) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L47"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            _b = (_b | ((1 : go.GoUInt8)) : go.GoUInt8);
        };
        _buf[(1 : go.GoInt)] = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L51"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_buf.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>), (@:checkr _x ?? throw "null pointer dereference")._prec);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L53"
        if ((@:checkr _x ?? throw "null pointer dereference")._form == ((1 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L54"
            go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint32((_buf.__slice__((6 : go.GoInt)) : go.Slice<go.GoUInt8>), ((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoUInt32));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L55"
            ((@:checkr _x ?? throw "null pointer dereference")._mant.__slice__((((@:checkr _x ?? throw "null pointer dereference")._mant.length) - _n : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat)._bytes((_buf.__slice__((10 : go.GoInt)) : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatmarsh.go#L58"
        return { _0 : _buf, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function scan( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _s:go._internal.fmt.Fmt_scanstate.ScanState, _ch:go.GoInt32):go.Error {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L299"
        _s.skipSpace();
        var __tmp__ = _z._scan(go.Go.asInterface((new go._internal.math.big.Big_t_bytereader.T_byteReader(_s) : go._internal.math.big.Big_t_bytereader.T_byteReader), _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_t_bytereaderdott_bytereader.__type__godot_internaldotmathdotbigdotBig_t_bytereaderdotT_byteReader), (0 : go.GoInt)), __7:go.Ref<go._internal.math.big.Big_float_.Float_> = __tmp__._0, __8:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L301"
        return _err;
    }
    @:keep
    @:tdfield
    static public function parse( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _s:go.GoString, _base:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_float_.Float_>; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        var _f = (null : go.Ref<go._internal.math.big.Big_float_.Float_>), _b = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L261"
        if (((_s.length == (3 : go.GoInt)) && (((_s == ("Inf" : go.GoString)) || (_s == ("inf" : go.GoString)) : Bool)) : Bool)) {
            _f = _z.setInf(false);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L263"
            return { _0 : _f, _1 : _b, _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L265"
        if ((((_s.length) == ((4 : go.GoInt)) && (((_s[(0 : go.GoInt)] == (43 : go.GoUInt8)) || (_s[(0 : go.GoInt)] == (45 : go.GoUInt8)) : Bool)) : Bool) && ((((_s.__slice__((1 : go.GoInt)) : go.GoString) == ("Inf" : go.GoString)) || ((_s.__slice__((1 : go.GoInt)) : go.GoString) == ("inf" : go.GoString)) : Bool)) : Bool)) {
            _f = _z.setInf(_s[(0 : go.GoInt)] == ((45 : go.GoUInt8)));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L267"
            return { _0 : _f, _1 : _b, _2 : _err };
        };
        var _r = go._internal.strings.Strings_newreader.newReader(_s?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L271"
        {
            {
                var __tmp__ = _z._scan(go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader })), _base);
                _f = @:tmpset0 __tmp__._0;
                _b = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L272"
                return { _0 : _f, _1 : _b, _2 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L276"
        {
            var __tmp__ = _r.readByte(), _ch:go.GoUInt8 = __tmp__._0, _err2:go.Error = __tmp__._1;
            if (_err2 == null) {
                _err = go._internal.fmt.Fmt_errorf.errorf(("expected end of string, found %q" : go.GoString), new go.AnyInterface(_ch, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint8_kind))));
            } else if (({
                final __t__ = _err2;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) != (({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                _err = _err2;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L282"
        return { _0 : _f, _1 : _b, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function _pow5( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _n:go.GoUInt64):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L191"
        if ((_n <= (27i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L192"
            return _z.setUint64(go._internal.math.big.Big__pow5tab._pow5tab[(_n : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L196"
        _z.setUint64(go._internal.math.big.Big__pow5tab._pow5tab[((27i64 : go.GoUInt64) : go.GoInt)]);
        _n = (_n - ((27i64 : go.GoUInt64)) : go.GoUInt64);
        var _f = (go.Go.setRef(({} : go._internal.math.big.Big_float_.Float_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_float_dotfloat_.__type__godot_internaldotmathdotbigdotBig_float_dotFloat_ })) : go.Ref<go._internal.math.big.Big_float_.Float_>).setPrec((_z.prec() + (64u32 : go.GoUInt) : go.GoUInt)).setUint64((5i64 : go.GoUInt64));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L203"
        while ((_n > (0i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L204"
            if ((_n & (1i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L205"
                _z.mul(_z, _f);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L207"
            _f.mul(_f, _f);
            _n = (_n >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L211"
        return _z;
    }
    @:keep
    @:tdfield
    static public function _scan( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _r:go._internal.io.Io_bytescanner.ByteScanner, _base:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_float_.Float_>; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        var _f = (null : go.Ref<go._internal.math.big.Big_float_.Float_>), _b = (0 : go.GoInt), _err = (null : go.Error);
        var _prec = ((@:checkr _z ?? throw "null pointer dereference")._prec : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L35"
        if (_prec == ((0u32 : go.GoUInt32))) {
            _prec = (64u32 : go.GoUInt32);
        };
        (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
        {
            var __tmp__ = go._internal.math.big.Big__scansign._scanSign(_r);
            (@:checkr _z ?? throw "null pointer dereference")._neg = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L44"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L45"
            return { _0 : _f, _1 : _b, _2 : _err };
        };
        var _fcount:go.GoInt = (0 : go.GoInt);
        {
            var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._mant._scan(_r, _base, true);
            (@:checkr _z ?? throw "null pointer dereference")._mant = @:tmpset0 __tmp__._0;
            _b = @:tmpset0 __tmp__._1;
            _fcount = @:tmpset0 __tmp__._2;
            _err = @:tmpset0 __tmp__._3;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L51"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L52"
            return { _0 : _f, _1 : _b, _2 : _err };
        };
        var _exp:go.GoInt64 = (0 : go.GoInt64);
        var _ebase:go.GoInt = (0 : go.GoInt);
        {
            var __tmp__ = go._internal.math.big.Big__scanexponent._scanExponent(_r, true, _base == ((0 : go.GoInt)));
            _exp = @:tmpset0 __tmp__._0;
            _ebase = @:tmpset0 __tmp__._1;
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L59"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L60"
            return { _0 : _f, _1 : _b, _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L64"
        if (((@:checkr _z ?? throw "null pointer dereference")._mant.length) == ((0 : go.GoInt))) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = _prec;
            (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            _f = _z;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L69"
            return { _0 : _f, _1 : _b, _2 : _err };
        };
        var _exp2 = ((((@:checkr _z ?? throw "null pointer dereference")._mant.length : go.GoInt64) * (32i64 : go.GoInt64) : go.GoInt64) - go._internal.math.big.Big__fnorm._fnorm((@:checkr _z ?? throw "null pointer dereference")._mant) : go.GoInt64);
        var _exp5 = ((0i64 : go.GoInt64) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L89"
        if ((_fcount < (0 : go.GoInt) : Bool)) {
            var _d = (_fcount : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L94"
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    {
                        final __value__ = _b;
                        if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == (10 : go.GoInt)))) {
                            _exp5 = _d;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L97"
                            @:fallthrough {
                                __switchIndex__ = 1;
                                __run__ = true;
                                continue;
                            };
                            break;
                        } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (2 : go.GoInt)))) {
                            _exp2 = (_exp2 + (_d) : go.GoInt64);
                            break;
                            break;
                        } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == (8 : go.GoInt)))) {
                            _exp2 = (_exp2 + ((_d * (3i64 : go.GoInt64) : go.GoInt64)) : go.GoInt64);
                            break;
                            break;
                        } else if (__switchIndex__ == 3 || (__switchIndex__ == -1 && (__value__ == (16 : go.GoInt)))) {
                            _exp2 = (_exp2 + ((_d * (4i64 : go.GoInt64) : go.GoInt64)) : go.GoInt64);
                            break;
                            break;
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L105"
                            throw new go.AnyInterface(("unexpected mantissa base" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                            break;
                        };
                    };
                    break;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L111"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _ebase;
                    if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == (10 : go.GoInt)))) {
                        _exp5 = (_exp5 + (_exp) : go.GoInt64);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L114"
                        @:fallthrough {
                            __switchIndex__ = 1;
                            __run__ = true;
                            continue;
                        };
                        break;
                    } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (2 : go.GoInt)))) {
                        _exp2 = (_exp2 + (_exp) : go.GoInt64);
                        break;
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L118"
                        throw new go.AnyInterface(("unexpected exponent base" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                        break;
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L123"
        if ((((-2147483648i64 : go.GoInt64) <= _exp2 : Bool) && (_exp2 <= (2147483647i64 : go.GoInt64) : Bool) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = _prec;
            (@:checkr _z ?? throw "null pointer dereference")._form = (1 : go._internal.math.big.Big_t_form.T_form);
            (@:checkr _z ?? throw "null pointer dereference")._exp = (_exp2 : go.GoInt32);
            _f = _z;
        } else {
            _err = go._internal.fmt.Fmt_errorf.errorf(("exponent overflow" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L130"
            return { _0 : _f, _1 : _b, _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L133"
        if (_exp5 == ((0i64 : go.GoInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L135"
            _z._round((0u32 : go.GoUInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L136"
            return { _0 : _f, _1 : _b, _2 : _err };
        };
        var _p = (go.Go.setRef(({} : go._internal.math.big.Big_float_.Float_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_float_dotfloat_.__type__godot_internaldotmathdotbigdotBig_float_dotFloat_ })) : go.Ref<go._internal.math.big.Big_float_.Float_>).setPrec((_z.prec() + (64u32 : go.GoUInt) : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L142"
        if ((_exp5 < (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L143"
            _z.quo(_z, _p._pow5((-_exp5 : go.GoUInt64)));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L145"
            _z.mul(_z, _p._pow5((_exp5 : go.GoUInt64)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L148"
        return { _0 : _f, _1 : _b, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function setString( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _s:go.GoString):{ var _0 : go.Ref<go._internal.math.big.Big_float_.Float_>; var _1 : Bool; } {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L23"
        {
            var __tmp__ = _z.parse(_s?.__copy__(), (0 : go.GoInt)), _f:go.Ref<go._internal.math.big.Big_float_.Float_> = __tmp__._0, __7:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L24"
                return { _0 : _f, _1 : true };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/floatconv.go#L26"
        return { _0 : null, _1 : false };
    }
    @:keep
    @:tdfield
    static public function _ord( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        var _m:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1717"
        {
            final __value__ = (@:checkr _x ?? throw "null pointer dereference")._form;
            if (__value__ == ((1 : go._internal.math.big.Big_t_form.T_form))) {
                _m = (1 : go.GoInt);
            } else if (__value__ == ((0 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1721"
                return (0 : go.GoInt);
            } else if (__value__ == ((2 : go._internal.math.big.Big_t_form.T_form))) {
                _m = (2 : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1725"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            _m = -_m;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1728"
        return _m;
    }
    @:keep
    @:tdfield
    static public function cmp( _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1682"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1683"
            _x._validate();
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1684"
            _y._validate();
        };
        var _mx = (_x._ord() : go.GoInt);
        var _my = (_y._ord() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1689"
        if ((_mx < _my : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1691"
            return (-1 : go.GoInt);
        } else if ((_mx > _my : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1693"
            return (1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1698"
        {
            final __value__ = _mx;
            if (__value__ == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1700"
                return _y._ucmp(_x);
            } else if (__value__ == ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1702"
                return _x._ucmp(_y);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1705"
        return (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function quo( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1636"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1637"
            _x._validate();
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1638"
            _y._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1641"
        if ((@:checkr _z ?? throw "null pointer dereference")._prec == ((0u32 : go.GoUInt32))) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = go._internal.math.big.Big__umax32._umax32((@:checkr _x ?? throw "null pointer dereference")._prec, (@:checkr _y ?? throw "null pointer dereference")._prec);
        };
        (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg != ((@:checkr _y ?? throw "null pointer dereference")._neg);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1647"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == (1 : go._internal.math.big.Big_t_form.T_form)) && ((@:checkr _y ?? throw "null pointer dereference")._form == (1 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1649"
            _z._uquo(_x, _y);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1650"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1654"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == ((0 : go._internal.math.big.Big_t_form.T_form)) && (@:checkr _y ?? throw "null pointer dereference")._form == ((0 : go._internal.math.big.Big_t_form.T_form)) : Bool) || ((@:checkr _x ?? throw "null pointer dereference")._form == ((2 : go._internal.math.big.Big_t_form.T_form)) && (@:checkr _y ?? throw "null pointer dereference")._form == ((2 : go._internal.math.big.Big_t_form.T_form)) : Bool) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1660"
            throw new go.AnyInterface(go.Go.asInterface((new go._internal.math.big.Big_errnan.ErrNaN(("division of zero by zero or infinity by infinity" : go.GoString)) : go._internal.math.big.Big_errnan.ErrNaN), _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1663"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == (0 : go._internal.math.big.Big_t_form.T_form)) || ((@:checkr _y ?? throw "null pointer dereference")._form == (2 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1667"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._form = (2 : go._internal.math.big.Big_t_form.T_form);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1673"
        return _z;
    }
    @:keep
    @:tdfield
    static public function mul( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1591"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1592"
            _x._validate();
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1593"
            _y._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1596"
        if ((@:checkr _z ?? throw "null pointer dereference")._prec == ((0u32 : go.GoUInt32))) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = go._internal.math.big.Big__umax32._umax32((@:checkr _x ?? throw "null pointer dereference")._prec, (@:checkr _y ?? throw "null pointer dereference")._prec);
        };
        (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg != ((@:checkr _y ?? throw "null pointer dereference")._neg);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1602"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == (1 : go._internal.math.big.Big_t_form.T_form)) && ((@:checkr _y ?? throw "null pointer dereference")._form == (1 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1604"
            _z._umul(_x, _y);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1605"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1609"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == ((0 : go._internal.math.big.Big_t_form.T_form)) && (@:checkr _y ?? throw "null pointer dereference")._form == ((2 : go._internal.math.big.Big_t_form.T_form)) : Bool) || ((@:checkr _x ?? throw "null pointer dereference")._form == ((2 : go._internal.math.big.Big_t_form.T_form)) && (@:checkr _y ?? throw "null pointer dereference")._form == ((0 : go._internal.math.big.Big_t_form.T_form)) : Bool) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1615"
            throw new go.AnyInterface(go.Go.asInterface((new go._internal.math.big.Big_errnan.ErrNaN(("multiplication of zero with infinity" : go.GoString)) : go._internal.math.big.Big_errnan.ErrNaN), _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1618"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == (2 : go._internal.math.big.Big_t_form.T_form)) || ((@:checkr _y ?? throw "null pointer dereference")._form == (2 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._form = (2 : go._internal.math.big.Big_t_form.T_form);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1622"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1628"
        return _z;
    }
    @:keep
    @:tdfield
    static public function sub( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1524"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1525"
            _x._validate();
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1526"
            _y._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1529"
        if ((@:checkr _z ?? throw "null pointer dereference")._prec == ((0u32 : go.GoUInt32))) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = go._internal.math.big.Big__umax32._umax32((@:checkr _x ?? throw "null pointer dereference")._prec, (@:checkr _y ?? throw "null pointer dereference")._prec);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1533"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == (1 : go._internal.math.big.Big_t_form.T_form)) && ((@:checkr _y ?? throw "null pointer dereference")._form == (1 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            var _yneg = ((@:checkr _y ?? throw "null pointer dereference")._neg : Bool);
            (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1537"
            if ((@:checkr _x ?? throw "null pointer dereference")._neg != (_yneg)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1540"
                _z._uadd(_x, _y);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1544"
                if ((_x._ucmp(_y) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1545"
                    _z._usub(_x, _y);
                } else {
                    (@:checkr _z ?? throw "null pointer dereference")._neg = !(@:checkr _z ?? throw "null pointer dereference")._neg;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1548"
                    _z._usub(_y, _x);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1551"
            if ((((@:checkr _z ?? throw "null pointer dereference")._form == ((0 : go._internal.math.big.Big_t_form.T_form)) && (@:checkr _z ?? throw "null pointer dereference")._mode == ((4 : go._internal.math.big.Big_roundingmode.RoundingMode)) : Bool) && ((@:checkr _z ?? throw "null pointer dereference")._acc == (0 : go._internal.math.big.Big_accuracy.Accuracy)) : Bool)) {
                (@:checkr _z ?? throw "null pointer dereference")._neg = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1554"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1557"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == ((2 : go._internal.math.big.Big_t_form.T_form)) && (@:checkr _y ?? throw "null pointer dereference")._form == ((2 : go._internal.math.big.Big_t_form.T_form)) : Bool) && ((@:checkr _x ?? throw "null pointer dereference")._neg == (@:checkr _y ?? throw "null pointer dereference")._neg) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1564"
            throw new go.AnyInterface(go.Go.asInterface((new go._internal.math.big.Big_errnan.ErrNaN(("subtraction of infinities with equal signs" : go.GoString)) : go._internal.math.big.Big_errnan.ErrNaN), _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1567"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == (0 : go._internal.math.big.Big_t_form.T_form)) && ((@:checkr _y ?? throw "null pointer dereference")._form == (0 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            (@:checkr _z ?? throw "null pointer dereference")._neg = ((@:checkr _x ?? throw "null pointer dereference")._neg && !(@:checkr _y ?? throw "null pointer dereference")._neg : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1572"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1575"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == (2 : go._internal.math.big.Big_t_form.T_form)) || ((@:checkr _y ?? throw "null pointer dereference")._form == (0 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1578"
            return _z.set(_x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1583"
        return _z.neg(_y);
    }
    @:keep
    @:tdfield
    static public function add( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1450"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1451"
            _x._validate();
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1452"
            _y._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1455"
        if ((@:checkr _z ?? throw "null pointer dereference")._prec == ((0u32 : go.GoUInt32))) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = go._internal.math.big.Big__umax32._umax32((@:checkr _x ?? throw "null pointer dereference")._prec, (@:checkr _y ?? throw "null pointer dereference")._prec);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1459"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == (1 : go._internal.math.big.Big_t_form.T_form)) && ((@:checkr _y ?? throw "null pointer dereference")._form == (1 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            var _yneg = ((@:checkr _y ?? throw "null pointer dereference")._neg : Bool);
            (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1470"
            if ((@:checkr _x ?? throw "null pointer dereference")._neg == (_yneg)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1473"
                _z._uadd(_x, _y);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1477"
                if ((_x._ucmp(_y) > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1478"
                    _z._usub(_x, _y);
                } else {
                    (@:checkr _z ?? throw "null pointer dereference")._neg = !(@:checkr _z ?? throw "null pointer dereference")._neg;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1481"
                    _z._usub(_y, _x);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1484"
            if ((((@:checkr _z ?? throw "null pointer dereference")._form == ((0 : go._internal.math.big.Big_t_form.T_form)) && (@:checkr _z ?? throw "null pointer dereference")._mode == ((4 : go._internal.math.big.Big_roundingmode.RoundingMode)) : Bool) && ((@:checkr _z ?? throw "null pointer dereference")._acc == (0 : go._internal.math.big.Big_accuracy.Accuracy)) : Bool)) {
                (@:checkr _z ?? throw "null pointer dereference")._neg = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1487"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1490"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == ((2 : go._internal.math.big.Big_t_form.T_form)) && (@:checkr _y ?? throw "null pointer dereference")._form == ((2 : go._internal.math.big.Big_t_form.T_form)) : Bool) && ((@:checkr _x ?? throw "null pointer dereference")._neg != (@:checkr _y ?? throw "null pointer dereference")._neg) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1497"
            throw new go.AnyInterface(go.Go.asInterface((new go._internal.math.big.Big_errnan.ErrNaN(("addition of infinities with opposite signs" : go.GoString)) : go._internal.math.big.Big_errnan.ErrNaN), _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1500"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == (0 : go._internal.math.big.Big_t_form.T_form)) && ((@:checkr _y ?? throw "null pointer dereference")._form == (0 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            (@:checkr _z ?? throw "null pointer dereference")._neg = ((@:checkr _x ?? throw "null pointer dereference")._neg && (@:checkr _y ?? throw "null pointer dereference")._neg : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1505"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1508"
        if ((((@:checkr _x ?? throw "null pointer dereference")._form == (2 : go._internal.math.big.Big_t_form.T_form)) || ((@:checkr _y ?? throw "null pointer dereference")._form == (0 : go._internal.math.big.Big_t_form.T_form)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1511"
            return _z.set(_x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1516"
        return _z.set(_y);
    }
    @:keep
    @:tdfield
    static public function _ucmp( _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1388"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1389"
            go._internal.math.big.Big__validatebinaryoperands._validateBinaryOperands(_x, _y);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1392"
        if (((@:checkr _x ?? throw "null pointer dereference")._exp < (@:checkr _y ?? throw "null pointer dereference")._exp : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1394"
            return (-1 : go.GoInt);
        } else if (((@:checkr _x ?? throw "null pointer dereference")._exp > (@:checkr _y ?? throw "null pointer dereference")._exp : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1396"
            return (1 : go.GoInt);
        };
        var _i = ((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoInt);
        var _j = ((@:checkr _y ?? throw "null pointer dereference")._mant.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1403"
        while (((_i > (0 : go.GoInt) : Bool) || (_j > (0 : go.GoInt) : Bool) : Bool)) {
            var _xm:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _ym:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1405"
            if ((_i > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1406"
                _i--;
                _xm = (@:checkr _x ?? throw "null pointer dereference")._mant[(_i : go.GoInt)];
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1409"
            if ((_j > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1410"
                _j--;
                _ym = (@:checkr _y ?? throw "null pointer dereference")._mant[(_j : go.GoInt)];
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1413"
            if ((_xm < _ym : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1415"
                return (-1 : go.GoInt);
            } else if ((_xm > _ym : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1417"
                return (1 : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1421"
        return (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _uquo( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):Void {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1343"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1344"
            go._internal.math.big.Big__validatebinaryoperands._validateBinaryOperands(_x, _y);
        };
        var _n = ((((@:checkr _z ?? throw "null pointer dereference")._prec / (32u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt) + (1 : go.GoInt) : go.GoInt);
        var _xadj = ((@:checkr _x ?? throw "null pointer dereference")._mant : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1354"
        {
            var _d = ((_n - ((@:checkr _x ?? throw "null pointer dereference")._mant.length) : go.GoInt) + ((@:checkr _y ?? throw "null pointer dereference")._mant.length) : go.GoInt);
            if ((_d > (0 : go.GoInt) : Bool)) {
                _xadj = (new go.Slice<go._internal.math.big.Big_word.Word>((((@:checkr _x ?? throw "null pointer dereference")._mant.length) + _d : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.math.big.Big_t_nat.T_nat);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1357"
                (_xadj.__slice__(_d) : go._internal.math.big.Big_t_nat.T_nat).__copyTo__((@:checkr _x ?? throw "null pointer dereference")._mant);
            };
        };
        var _d = ((_xadj.length) - ((@:checkr _y ?? throw "null pointer dereference")._mant.length) : go.GoInt);
        var _r:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        {
            var __tmp__ = (@:checkr _z ?? throw "null pointer dereference")._mant._div(null, _xadj, (@:checkr _y ?? throw "null pointer dereference")._mant);
            (@:checkr _z ?? throw "null pointer dereference")._mant = @:tmpset0 __tmp__._0;
            _r = @:tmpset0 __tmp__._1;
        };
        var _e = ((((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoInt64) - ((@:checkr _y ?? throw "null pointer dereference")._exp : go.GoInt64) : go.GoInt64) - (((_d - ((@:checkr _z ?? throw "null pointer dereference")._mant.length) : go.GoInt) : go.GoInt64) * (32i64 : go.GoInt64) : go.GoInt64) : go.GoInt64);
        var _sbit:go.GoUInt = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1377"
        if (((_r.length) > (0 : go.GoInt) : Bool)) {
            _sbit = (1u32 : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1381"
        _z._setExpAndRound((_e - go._internal.math.big.Big__fnorm._fnorm((@:checkr _z ?? throw "null pointer dereference")._mant) : go.GoInt64), _sbit);
    }
    @:keep
    @:tdfield
    static public function _umul( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):Void {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1320"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1321"
            go._internal.math.big.Big__validatebinaryoperands._validateBinaryOperands(_x, _y);
        };
        var _e = (((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoInt64) + ((@:checkr _y ?? throw "null pointer dereference")._exp : go.GoInt64) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1331"
        if (_x == (_y)) {
            (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._sqr((@:checkr _x ?? throw "null pointer dereference")._mant);
        } else {
            (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._mul((@:checkr _x ?? throw "null pointer dereference")._mant, (@:checkr _y ?? throw "null pointer dereference")._mant);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1336"
        _z._setExpAndRound((_e - go._internal.math.big.Big__fnorm._fnorm((@:checkr _z ?? throw "null pointer dereference")._mant) : go.GoInt64), (0u32 : go.GoUInt));
    }
    @:keep
    @:tdfield
    static public function _usub( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):Void {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1272"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1273"
            go._internal.math.big.Big__validatebinaryoperands._validateBinaryOperands(_x, _y);
        };
        var _ex = (((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoInt64) - (((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoInt64) * (32i64 : go.GoInt64) : go.GoInt64) : go.GoInt64);
        var _ey = (((@:checkr _y ?? throw "null pointer dereference")._exp : go.GoInt64) - (((@:checkr _y ?? throw "null pointer dereference")._mant.length : go.GoInt64) * (32i64 : go.GoInt64) : go.GoInt64) : go.GoInt64);
        var _al = (go._internal.math.big.Big__alias._alias((@:checkr _z ?? throw "null pointer dereference")._mant, (@:checkr _x ?? throw "null pointer dereference")._mant) || go._internal.math.big.Big__alias._alias((@:checkr _z ?? throw "null pointer dereference")._mant, (@:checkr _y ?? throw "null pointer dereference")._mant) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1281"
        if ((_ex < _ey : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1283"
            if (_al) {
                var _t = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shl((@:checkr _y ?? throw "null pointer dereference")._mant, ((_ey - _ex : go.GoInt64) : go.GoUInt)) : go._internal.math.big.Big_t_nat.T_nat);
                (@:checkr _z ?? throw "null pointer dereference")._mant = _t._sub((@:checkr _x ?? throw "null pointer dereference")._mant, _t);
            } else {
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._shl((@:checkr _y ?? throw "null pointer dereference")._mant, ((_ey - _ex : go.GoInt64) : go.GoUInt));
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._sub((@:checkr _x ?? throw "null pointer dereference")._mant, (@:checkr _z ?? throw "null pointer dereference")._mant);
            };
        } else if ((_ex > _ey : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1294"
            if (_al) {
                var _t = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shl((@:checkr _x ?? throw "null pointer dereference")._mant, ((_ex - _ey : go.GoInt64) : go.GoUInt)) : go._internal.math.big.Big_t_nat.T_nat);
                (@:checkr _z ?? throw "null pointer dereference")._mant = _t._sub(_t, (@:checkr _y ?? throw "null pointer dereference")._mant);
            } else {
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._shl((@:checkr _x ?? throw "null pointer dereference")._mant, ((_ex - _ey : go.GoInt64) : go.GoUInt));
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._sub((@:checkr _z ?? throw "null pointer dereference")._mant, (@:checkr _y ?? throw "null pointer dereference")._mant);
            };
            _ex = _ey;
        } else {
            (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._sub((@:checkr _x ?? throw "null pointer dereference")._mant, (@:checkr _y ?? throw "null pointer dereference")._mant);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1305"
        if (((@:checkr _z ?? throw "null pointer dereference")._mant.length) == ((0 : go.GoInt))) {
            (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            (@:checkr _z ?? throw "null pointer dereference")._neg = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1309"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1313"
        _z._setExpAndRound(((_ex + (((@:checkr _z ?? throw "null pointer dereference")._mant.length : go.GoInt64) * (32i64 : go.GoInt64) : go.GoInt64) : go.GoInt64) - go._internal.math.big.Big__fnorm._fnorm((@:checkr _z ?? throw "null pointer dereference")._mant) : go.GoInt64), (0u32 : go.GoUInt));
    }
    @:keep
    @:tdfield
    static public function _uadd( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):Void {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1223"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1224"
            go._internal.math.big.Big__validatebinaryoperands._validateBinaryOperands(_x, _y);
        };
        var _ex = (((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoInt64) - (((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoInt64) * (32i64 : go.GoInt64) : go.GoInt64) : go.GoInt64);
        var _ey = (((@:checkr _y ?? throw "null pointer dereference")._exp : go.GoInt64) - (((@:checkr _y ?? throw "null pointer dereference")._mant.length : go.GoInt64) * (32i64 : go.GoInt64) : go.GoInt64) : go.GoInt64);
        var _al = (go._internal.math.big.Big__alias._alias((@:checkr _z ?? throw "null pointer dereference")._mant, (@:checkr _x ?? throw "null pointer dereference")._mant) || go._internal.math.big.Big__alias._alias((@:checkr _z ?? throw "null pointer dereference")._mant, (@:checkr _y ?? throw "null pointer dereference")._mant) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1236"
        if ((_ex < _ey : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1238"
            if (_al) {
                var _t = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shl((@:checkr _y ?? throw "null pointer dereference")._mant, ((_ey - _ex : go.GoInt64) : go.GoUInt)) : go._internal.math.big.Big_t_nat.T_nat);
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._add((@:checkr _x ?? throw "null pointer dereference")._mant, _t);
            } else {
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._shl((@:checkr _y ?? throw "null pointer dereference")._mant, ((_ey - _ex : go.GoInt64) : go.GoUInt));
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._add((@:checkr _x ?? throw "null pointer dereference")._mant, (@:checkr _z ?? throw "null pointer dereference")._mant);
            };
        } else if ((_ex > _ey : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1249"
            if (_al) {
                var _t = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shl((@:checkr _x ?? throw "null pointer dereference")._mant, ((_ex - _ey : go.GoInt64) : go.GoUInt)) : go._internal.math.big.Big_t_nat.T_nat);
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._add(_t, (@:checkr _y ?? throw "null pointer dereference")._mant);
            } else {
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._shl((@:checkr _x ?? throw "null pointer dereference")._mant, ((_ex - _ey : go.GoInt64) : go.GoUInt));
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._add((@:checkr _z ?? throw "null pointer dereference")._mant, (@:checkr _y ?? throw "null pointer dereference")._mant);
            };
            _ex = _ey;
        } else {
            (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._add((@:checkr _x ?? throw "null pointer dereference")._mant, (@:checkr _y ?? throw "null pointer dereference")._mant);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1260"
        _z._setExpAndRound(((_ex + (((@:checkr _z ?? throw "null pointer dereference")._mant.length : go.GoInt64) * (32i64 : go.GoInt64) : go.GoInt64) : go.GoInt64) - go._internal.math.big.Big__fnorm._fnorm((@:checkr _z ?? throw "null pointer dereference")._mant) : go.GoInt64), (0u32 : go.GoUInt));
    }
    @:keep
    @:tdfield
    static public function neg( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1191"
        _z.set(_x);
        (@:checkr _z ?? throw "null pointer dereference")._neg = !(@:checkr _z ?? throw "null pointer dereference")._neg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1193"
        return _z;
    }
    @:keep
    @:tdfield
    static public function abs( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1183"
        _z.set(_x);
        (@:checkr _z ?? throw "null pointer dereference")._neg = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1185"
        return _z;
    }
    @:keep
    @:tdfield
    static public function rat( _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _z:go.Ref<go._internal.math.big.Big_rat.Rat>):{ var _0 : go.Ref<go._internal.math.big.Big_rat.Rat>; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1139"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1140"
            _x._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1143"
        if ((({
            final value = _z;
            (value == null || (value : Dynamic).__nil__);
        }) && ((@:checkr _x ?? throw "null pointer dereference")._form <= (1 : go._internal.math.big.Big_t_form.T_form) : Bool) : Bool)) {
            _z = (go.Go.setRef(({} : go._internal.math.big.Big_rat.Rat), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_ratdotrat.__type__godot_internaldotmathdotbigdotBig_ratdotRat })) : go.Ref<go._internal.math.big.Big_rat.Rat>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1147"
        {
            final __value__ = (@:checkr _x ?? throw "null pointer dereference")._form;
            if (__value__ == ((1 : go._internal.math.big.Big_t_form.T_form))) {
                var _allBits = (((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoInt32) * (32 : go.GoInt32) : go.GoInt32);
                (@:checkr _z ?? throw "null pointer dereference")._a._neg = (@:checkr _x ?? throw "null pointer dereference")._neg;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1153"
                if (((@:checkr _x ?? throw "null pointer dereference")._exp > _allBits : Bool)) {
                    (@:checkr _z ?? throw "null pointer dereference")._a._abs = (@:checkr _z ?? throw "null pointer dereference")._a._abs._shl((@:checkr _x ?? throw "null pointer dereference")._mant, (((@:checkr _x ?? throw "null pointer dereference")._exp - _allBits : go.GoInt32) : go.GoUInt));
                    (@:checkr _z ?? throw "null pointer dereference")._b._abs = ((@:checkr _z ?? throw "null pointer dereference")._b._abs.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
                } else if (((@:checkr _x ?? throw "null pointer dereference")._exp < _allBits : Bool)) {
                    (@:checkr _z ?? throw "null pointer dereference")._a._abs = (@:checkr _z ?? throw "null pointer dereference")._a._abs._set((@:checkr _x ?? throw "null pointer dereference")._mant);
                    var _t = ((@:checkr _z ?? throw "null pointer dereference")._b._abs._setUint64((1i64 : go.GoUInt64)) : go._internal.math.big.Big_t_nat.T_nat);
                    (@:checkr _z ?? throw "null pointer dereference")._b._abs = _t._shl(_t, ((_allBits - (@:checkr _x ?? throw "null pointer dereference")._exp : go.GoInt32) : go.GoUInt));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1166"
                    _z._norm();
                } else {
                    (@:checkr _z ?? throw "null pointer dereference")._a._abs = (@:checkr _z ?? throw "null pointer dereference")._a._abs._set((@:checkr _x ?? throw "null pointer dereference")._mant);
                    (@:checkr _z ?? throw "null pointer dereference")._b._abs = ((@:checkr _z ?? throw "null pointer dereference")._b._abs.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1168"
                return { _0 : _z, _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
            } else if (__value__ == ((0 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1171"
                return { _0 : _z.setInt64((0i64 : go.GoInt64)), _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
            } else if (__value__ == ((2 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1174"
                return { _0 : null, _1 : go._internal.math.big.Big__makeacc._makeAcc((@:checkr _x ?? throw "null pointer dereference")._neg) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1177"
        throw new go.AnyInterface(("unreachable" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function int_( _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _z:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1083"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1084"
            _x._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1087"
        if ((({
            final value = _z;
            (value == null || (value : Dynamic).__nil__);
        }) && ((@:checkr _x ?? throw "null pointer dereference")._form <= (1 : go._internal.math.big.Big_t_form.T_form) : Bool) : Bool)) {
            _z = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1091"
        {
            final __value__ = (@:checkr _x ?? throw "null pointer dereference")._form;
            if (__value__ == ((1 : go._internal.math.big.Big_t_form.T_form))) {
                var _acc = (go._internal.math.big.Big__makeacc._makeAcc((@:checkr _x ?? throw "null pointer dereference")._neg) : go._internal.math.big.Big_accuracy.Accuracy);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1095"
                if (((@:checkr _x ?? throw "null pointer dereference")._exp <= (0 : go.GoInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1097"
                    return { _0 : _z.setInt64((0i64 : go.GoInt64)), _1 : _acc };
                };
                var _allBits = (((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoUInt) * (32u32 : go.GoUInt) : go.GoUInt);
                var _exp = ((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoUInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1105"
                if ((_x.minPrec() <= _exp : Bool)) {
                    _acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1109"
                if (({
                    final value = _z;
                    (value == null || (value : Dynamic).__nil__);
                })) {
                    _z = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
                };
                (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1113"
                if ((_exp > _allBits : Bool)) {
                    (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._shl((@:checkr _x ?? throw "null pointer dereference")._mant, (_exp - _allBits : go.GoUInt));
                } else if ((_exp < _allBits : Bool)) {
                    (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._shr((@:checkr _x ?? throw "null pointer dereference")._mant, (_allBits - _exp : go.GoUInt));
                } else {
                    (@:checkr _z ?? throw "null pointer dereference")._abs = (@:checkr _z ?? throw "null pointer dereference")._abs._set((@:checkr _x ?? throw "null pointer dereference")._mant);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1121"
                return { _0 : _z, _1 : _acc };
            } else if (__value__ == ((0 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1124"
                return { _0 : _z.setInt64((0i64 : go.GoInt64)), _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
            } else if (__value__ == ((2 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1127"
                return { _0 : null, _1 : go._internal.math.big.Big__makeacc._makeAcc((@:checkr _x ?? throw "null pointer dereference")._neg) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1130"
        throw new go.AnyInterface(("unreachable" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function float64( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):{ var _0 : go.GoFloat64; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L962"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L963"
            _x._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L966"
        {
            final __value__ = (@:checkr _x ?? throw "null pointer dereference")._form;
            if (__value__ == ((1 : go._internal.math.big.Big_t_form.T_form))) {
                {};
                var _e = ((@:checkr _x ?? throw "null pointer dereference")._exp - (1 : go.GoInt32) : go.GoInt32);
                var _p = (53 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L988"
                if ((_e < (-1022 : go.GoInt32) : Bool)) {
                    _p = ((1075 : go.GoInt) + (_e : go.GoInt) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L998"
                    if (((_p < (0 : go.GoInt) : Bool) || (_p == ((0 : go.GoInt)) && (@:checkr _x ?? throw "null pointer dereference")._mant._sticky(((((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoUInt) * (32u32 : go.GoUInt) : go.GoUInt) - (1u32 : go.GoUInt) : go.GoUInt)) == ((0u32 : go.GoUInt)) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1000"
                        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                            var _z:go.GoFloat64 = (0 : go.GoFloat64);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1002"
                            return { _0 : -_z, _1 : (1 : go._internal.math.big.Big_accuracy.Accuracy) };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1004"
                        return { _0 : (0 : go.GoFloat64), _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1009"
                    if (_p == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1010"
                        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1011"
                            return { _0 : (-5e-324 : go.GoFloat64), _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1013"
                        return { _0 : (5e-324 : go.GoFloat64), _1 : (1 : go._internal.math.big.Big_accuracy.Accuracy) };
                    };
                };
                var _r:go._internal.math.big.Big_float_.Float_ = ({} : go._internal.math.big.Big_float_.Float_);
                _r._prec = (_p : go.GoUInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1021"
                _r.set(_x);
                _e = (_r._exp - (1 : go.GoInt32) : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1027"
                if (((_r._form == (2 : go._internal.math.big.Big_t_form.T_form)) || (_e > (1023 : go.GoInt32) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1029"
                    if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1030"
                        return { _0 : go._internal.math.Math_inf.inf((-1 : go.GoInt)), _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1032"
                    return { _0 : go._internal.math.Math_inf.inf((1 : go.GoInt)), _1 : (1 : go._internal.math.big.Big_accuracy.Accuracy) };
                };
                var _sign:go.GoUInt64 = (0 : go.GoUInt64), _bexp:go.GoUInt64 = (0 : go.GoUInt64), _mant:go.GoUInt64 = (0 : go.GoUInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1038"
                if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                    _sign = (-9223372036854775808i64 : go.GoUInt64);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1044"
                if ((_e < (-1022 : go.GoInt32) : Bool)) {
                    _p = ((1075 : go.GoInt) + (_e : go.GoInt) : go.GoInt);
                    _mant = (go._internal.math.big.Big__msb64._msb64(_r._mant) >> (((64 : go.GoInt) - _p : go.GoInt) : go.GoUInt) : go.GoUInt64);
                } else {
                    _bexp = (((_e + (1023 : go.GoInt32) : go.GoInt32) : go.GoUInt64) << (52i64 : go.GoUInt64) : go.GoUInt64);
                    _mant = ((go._internal.math.big.Big__msb64._msb64(_r._mant) >> (11i64 : go.GoUInt64) : go.GoUInt64) & (4503599627370495i64 : go.GoUInt64) : go.GoUInt64);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1057"
                return { _0 : go._internal.math.Math_float64frombits.float64frombits(((_sign | _bexp : go.GoUInt64) | _mant : go.GoUInt64)), _1 : _r._acc };
            } else if (__value__ == ((0 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1060"
                if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                    var _z:go.GoFloat64 = (0 : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1062"
                    return { _0 : -_z, _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1064"
                return { _0 : (0 : go.GoFloat64), _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
            } else if (__value__ == ((2 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1067"
                if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1068"
                    return { _0 : go._internal.math.Math_inf.inf((-1 : go.GoInt)), _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1070"
                return { _0 : go._internal.math.Math_inf.inf((1 : go.GoInt)), _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L1073"
        throw new go.AnyInterface(("unreachable" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function float32( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):{ var _0 : go.GoFloat32; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L842"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L843"
            _x._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L846"
        {
            final __value__ = (@:checkr _x ?? throw "null pointer dereference")._form;
            if (__value__ == ((1 : go._internal.math.big.Big_t_form.T_form))) {
                {};
                var _e = ((@:checkr _x ?? throw "null pointer dereference")._exp - (1 : go.GoInt32) : go.GoInt32);
                var _p = (24 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L868"
                if ((_e < (-126 : go.GoInt32) : Bool)) {
                    _p = ((150 : go.GoInt) + (_e : go.GoInt) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L878"
                    if (((_p < (0 : go.GoInt) : Bool) || (_p == ((0 : go.GoInt)) && (@:checkr _x ?? throw "null pointer dereference")._mant._sticky(((((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoUInt) * (32u32 : go.GoUInt) : go.GoUInt) - (1u32 : go.GoUInt) : go.GoUInt)) == ((0u32 : go.GoUInt)) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L880"
                        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                            var _z:go.GoFloat32 = (0 : go.GoFloat32);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L882"
                            return { _0 : -_z, _1 : (1 : go._internal.math.big.Big_accuracy.Accuracy) };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L884"
                        return { _0 : (0 : go.GoFloat64), _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L889"
                    if (_p == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L890"
                        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L891"
                            return { _0 : (-1.401298464324817e-45 : go.GoFloat64), _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L893"
                        return { _0 : (1.401298464324817e-45 : go.GoFloat64), _1 : (1 : go._internal.math.big.Big_accuracy.Accuracy) };
                    };
                };
                var _r:go._internal.math.big.Big_float_.Float_ = ({} : go._internal.math.big.Big_float_.Float_);
                _r._prec = (_p : go.GoUInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L901"
                _r.set(_x);
                _e = (_r._exp - (1 : go.GoInt32) : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L907"
                if (((_r._form == (2 : go._internal.math.big.Big_t_form.T_form)) || (_e > (127 : go.GoInt32) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L909"
                    if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L910"
                        return { _0 : (go._internal.math.Math_inf.inf((-1 : go.GoInt)) : go.GoFloat32), _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L912"
                    return { _0 : (go._internal.math.Math_inf.inf((1 : go.GoInt)) : go.GoFloat32), _1 : (1 : go._internal.math.big.Big_accuracy.Accuracy) };
                };
                var _sign:go.GoUInt32 = (0 : go.GoUInt32), _bexp:go.GoUInt32 = (0 : go.GoUInt32), _mant:go.GoUInt32 = (0 : go.GoUInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L918"
                if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                    _sign = (-2147483648u32 : go.GoUInt32);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L924"
                if ((_e < (-126 : go.GoInt32) : Bool)) {
                    _p = ((150 : go.GoInt) + (_e : go.GoInt) : go.GoInt);
                    _mant = (go._internal.math.big.Big__msb32._msb32(_r._mant) >> (((32 : go.GoInt) - _p : go.GoInt) : go.GoUInt) : go.GoUInt32);
                } else {
                    _bexp = (((_e + (127 : go.GoInt32) : go.GoInt32) : go.GoUInt32) << (23i64 : go.GoUInt64) : go.GoUInt32);
                    _mant = ((go._internal.math.big.Big__msb32._msb32(_r._mant) >> (8i64 : go.GoUInt64) : go.GoUInt32) & (8388607u32 : go.GoUInt32) : go.GoUInt32);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L937"
                return { _0 : go._internal.math.Math_float32frombits.float32frombits(((_sign | _bexp : go.GoUInt32) | _mant : go.GoUInt32)), _1 : _r._acc };
            } else if (__value__ == ((0 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L940"
                if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                    var _z:go.GoFloat32 = (0 : go.GoFloat32);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L942"
                    return { _0 : -_z, _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L944"
                return { _0 : (0 : go.GoFloat64), _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
            } else if (__value__ == ((2 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L947"
                if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L948"
                    return { _0 : (go._internal.math.Math_inf.inf((-1 : go.GoInt)) : go.GoFloat32), _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L950"
                return { _0 : (go._internal.math.Math_inf.inf((1 : go.GoInt)) : go.GoFloat32), _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L953"
        throw new go.AnyInterface(("unreachable" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function int64( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):{ var _0 : go.GoInt64; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L787"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L788"
            _x._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L791"
        {
            final __value__ = (@:checkr _x ?? throw "null pointer dereference")._form;
            if (__value__ == ((1 : go._internal.math.big.Big_t_form.T_form))) {
                var _acc = (go._internal.math.big.Big__makeacc._makeAcc((@:checkr _x ?? throw "null pointer dereference")._neg) : go._internal.math.big.Big_accuracy.Accuracy);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L795"
                if (((@:checkr _x ?? throw "null pointer dereference")._exp <= (0 : go.GoInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L797"
                    return { _0 : (0i64 : go.GoInt64), _1 : _acc };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L802"
                if (((@:checkr _x ?? throw "null pointer dereference")._exp <= (63 : go.GoInt32) : Bool)) {
                    var _i = ((go._internal.math.big.Big__msb64._msb64((@:checkr _x ?? throw "null pointer dereference")._mant) >> (((64u32 : go.GoUInt32) - ((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoUInt32) : go.GoUInt32)) : go.GoUInt64) : go.GoInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L805"
                    if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                        _i = -_i;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L808"
                    if ((_x.minPrec() <= ((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoUInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L809"
                        return { _0 : _i, _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L811"
                    return { _0 : _i, _1 : _acc };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L813"
                if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L815"
                    if ((((@:checkr _x ?? throw "null pointer dereference")._exp == (64 : go.GoInt32)) && (_x.minPrec() == (1u32 : go.GoUInt)) : Bool)) {
                        _acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L818"
                    return { _0 : (-9223372036854775808i64 : go.GoInt64), _1 : _acc };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L821"
                return { _0 : (9223372036854775807i64 : go.GoInt64), _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
            } else if (__value__ == ((0 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L824"
                return { _0 : (0i64 : go.GoInt64), _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
            } else if (__value__ == ((2 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L827"
                if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L828"
                    return { _0 : (-9223372036854775808i64 : go.GoInt64), _1 : (1 : go._internal.math.big.Big_accuracy.Accuracy) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L830"
                return { _0 : (9223372036854775807i64 : go.GoInt64), _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L833"
        throw new go.AnyInterface(("unreachable" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function uint64( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):{ var _0 : go.GoUInt64; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L742"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L743"
            _x._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L746"
        {
            final __value__ = (@:checkr _x ?? throw "null pointer dereference")._form;
            if (__value__ == ((1 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L748"
                if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L749"
                    return { _0 : (0i64 : go.GoUInt64), _1 : (1 : go._internal.math.big.Big_accuracy.Accuracy) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L752"
                if (((@:checkr _x ?? throw "null pointer dereference")._exp <= (0 : go.GoInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L754"
                    return { _0 : (0i64 : go.GoUInt64), _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L757"
                if (((@:checkr _x ?? throw "null pointer dereference")._exp <= (64 : go.GoInt32) : Bool)) {
                    var _u = (go._internal.math.big.Big__msb64._msb64((@:checkr _x ?? throw "null pointer dereference")._mant) >> (((64u32 : go.GoUInt32) - ((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoUInt32) : go.GoUInt32)) : go.GoUInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L760"
                    if ((_x.minPrec() <= (64u32 : go.GoUInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L761"
                        return { _0 : _u, _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L763"
                    return { _0 : _u, _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L766"
                return { _0 : (-1i64 : go.GoUInt64), _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
            } else if (__value__ == ((0 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L769"
                return { _0 : (0i64 : go.GoUInt64), _1 : (0 : go._internal.math.big.Big_accuracy.Accuracy) };
            } else if (__value__ == ((2 : go._internal.math.big.Big_t_form.T_form))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L772"
                if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L773"
                    return { _0 : (0i64 : go.GoUInt64), _1 : (1 : go._internal.math.big.Big_accuracy.Accuracy) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L775"
                return { _0 : (-1i64 : go.GoUInt64), _1 : (-1 : go._internal.math.big.Big_accuracy.Accuracy) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L778"
        throw new go.AnyInterface(("unreachable" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function copy( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L679"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L680"
            _x._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L682"
        if (_z != (_x)) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = (@:checkr _x ?? throw "null pointer dereference")._prec;
            (@:checkr _z ?? throw "null pointer dereference")._mode = (@:checkr _x ?? throw "null pointer dereference")._mode;
            (@:checkr _z ?? throw "null pointer dereference")._acc = (@:checkr _x ?? throw "null pointer dereference")._acc;
            (@:checkr _z ?? throw "null pointer dereference")._form = (@:checkr _x ?? throw "null pointer dereference")._form;
            (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L688"
            if ((@:checkr _z ?? throw "null pointer dereference")._form == ((1 : go._internal.math.big.Big_t_form.T_form))) {
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._set((@:checkr _x ?? throw "null pointer dereference")._mant);
                (@:checkr _z ?? throw "null pointer dereference")._exp = (@:checkr _x ?? throw "null pointer dereference")._exp;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L693"
        return _z;
    }
    @:keep
    @:tdfield
    static public function set( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L655"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L656"
            _x._validate();
        };
        (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L659"
        if (_z != (_x)) {
            (@:checkr _z ?? throw "null pointer dereference")._form = (@:checkr _x ?? throw "null pointer dereference")._form;
            (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L662"
            if ((@:checkr _x ?? throw "null pointer dereference")._form == ((1 : go._internal.math.big.Big_t_form.T_form))) {
                (@:checkr _z ?? throw "null pointer dereference")._exp = (@:checkr _x ?? throw "null pointer dereference")._exp;
                (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._set((@:checkr _x ?? throw "null pointer dereference")._mant);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L666"
            if ((@:checkr _z ?? throw "null pointer dereference")._prec == ((0u32 : go.GoUInt32))) {
                (@:checkr _z ?? throw "null pointer dereference")._prec = (@:checkr _x ?? throw "null pointer dereference")._prec;
            } else if (((@:checkr _z ?? throw "null pointer dereference")._prec < (@:checkr _x ?? throw "null pointer dereference")._prec : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L669"
                _z._round((0u32 : go.GoUInt));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L672"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setInf( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _signbit:Bool):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
        (@:checkr _z ?? throw "null pointer dereference")._form = (2 : go._internal.math.big.Big_t_form.T_form);
        (@:checkr _z ?? throw "null pointer dereference")._neg = _signbit;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L645"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setRat( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L625"
        if (_x.isInt()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L626"
            return _z.setInt(_x.num());
        };
        var _a:go._internal.math.big.Big_float_.Float_ = ({} : go._internal.math.big.Big_float_.Float_), _b:go._internal.math.big.Big_float_.Float_ = ({} : go._internal.math.big.Big_float_.Float_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L629"
        _a.setInt(_x.num());
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L630"
        _b.setInt(_x.denom());
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L631"
        if ((@:checkr _z ?? throw "null pointer dereference")._prec == ((0u32 : go.GoUInt32))) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = go._internal.math.big.Big__umax32._umax32(_a._prec, _b._prec);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L634"
        return _z.quo((go.Go.setRef(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_float_dotfloat_.__type__godot_internaldotmathdotbigdotBig_float_dotFloat_ })) : go.Ref<go._internal.math.big.Big_float_.Float_>), (go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_float_dotfloat_.__type__godot_internaldotmathdotbigdotBig_float_dotFloat_ })) : go.Ref<go._internal.math.big.Big_float_.Float_>));
    }
    @:keep
    @:tdfield
    static public function setInt( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        var _bits = (_x.bitLen() : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L605"
        if ((@:checkr _z ?? throw "null pointer dereference")._prec == ((0u32 : go.GoUInt32))) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = go._internal.math.big.Big__umax32._umax32(_bits, (64u32 : go.GoUInt32));
        };
        (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
        (@:checkr _z ?? throw "null pointer dereference")._neg = (@:checkr _x ?? throw "null pointer dereference")._neg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L610"
        if (((@:checkr _x ?? throw "null pointer dereference")._abs.length) == ((0 : go.GoInt))) {
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L612"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._set((@:checkr _x ?? throw "null pointer dereference")._abs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L616"
        go._internal.math.big.Big__fnorm._fnorm((@:checkr _z ?? throw "null pointer dereference")._mant);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L617"
        _z._setExpAndRound((_bits : go.GoInt64), (0u32 : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L618"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setFloat64( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.GoFloat64):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L553"
        if ((@:checkr _z ?? throw "null pointer dereference")._prec == ((0u32 : go.GoUInt32))) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = (53u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L556"
        if (go._internal.math.Math_isnan.isNaN(_x)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L557"
            throw new go.AnyInterface(go.Go.asInterface((new go._internal.math.big.Big_errnan.ErrNaN(("Float.SetFloat64(NaN)" : go.GoString)) : go._internal.math.big.Big_errnan.ErrNaN), _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_errnandoterrnan.__type__godot_internaldotmathdotbigdotBig_errnandotErrNaN));
        };
        (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
        (@:checkr _z ?? throw "null pointer dereference")._neg = go._internal.math.Math_signbit.signbit(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L561"
        if (_x == ((0 : go.GoFloat64))) {
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L563"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L565"
        if (go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt))) {
            (@:checkr _z ?? throw "null pointer dereference")._form = (2 : go._internal.math.big.Big_t_form.T_form);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L567"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._form = (1 : go._internal.math.big.Big_t_form.T_form);
        var __tmp__ = go._internal.math.Math_frexp.frexp(_x), _fmant:go.GoFloat64 = __tmp__._0, _exp:go.GoInt = __tmp__._1;
        (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._setUint64(((-9223372036854775808i64 : go.GoUInt64) | (go._internal.math.Math_float64bits.float64bits(_fmant) << (11i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64));
        (@:checkr _z ?? throw "null pointer dereference")._exp = (_exp : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L574"
        if (((@:checkr _z ?? throw "null pointer dereference")._prec < (53u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L575"
            _z._round((0u32 : go.GoUInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L577"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setInt64( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.GoInt64):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        var _u = (_x : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L541"
        if ((_u < (0i64 : go.GoInt64) : Bool)) {
            _u = -_u;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L546"
        return _z._setBits64((_x < (0i64 : go.GoInt64) : Bool), (_u : go.GoUInt64));
    }
    @:keep
    @:tdfield
    static public function setUint64( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _x:go.GoUInt64):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L533"
        return _z._setBits64(false, _x);
    }
    @:keep
    @:tdfield
    static public function _setBits64( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _neg:Bool, _x:go.GoUInt64):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L509"
        if ((@:checkr _z ?? throw "null pointer dereference")._prec == ((0u32 : go.GoUInt32))) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = (64u32 : go.GoUInt32);
        };
        (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
        (@:checkr _z ?? throw "null pointer dereference")._neg = _neg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L514"
        if (_x == ((0i64 : go.GoUInt64))) {
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L516"
            return _z;
        };
        (@:checkr _z ?? throw "null pointer dereference")._form = (1 : go._internal.math.big.Big_t_form.T_form);
        var _s = (go._internal.math.bits.Bits_leadingzeros64.leadingZeros64(_x) : go.GoInt);
        (@:checkr _z ?? throw "null pointer dereference")._mant = (@:checkr _z ?? throw "null pointer dereference")._mant._setUint64((_x << (_s : go.GoUInt) : go.GoUInt64));
        (@:checkr _z ?? throw "null pointer dereference")._exp = (((64 : go.GoInt) - _s : go.GoInt) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L523"
        if (((@:checkr _z ?? throw "null pointer dereference")._prec < (64u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L524"
            _z._round((0u32 : go.GoUInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L526"
        return _z;
    }
    @:keep
    @:tdfield
    static public function _round( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _sbit:go.GoUInt):Void {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L400"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L401"
            _z._validate();
        };
        (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L405"
        if ((@:checkr _z ?? throw "null pointer dereference")._form != ((1 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L407"
            return;
        };
        var _m = ((@:checkr _z ?? throw "null pointer dereference")._mant.length : go.GoUInt32);
        var _bits = (_m * (32u32 : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L414"
        if ((_bits <= (@:checkr _z ?? throw "null pointer dereference")._prec : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L416"
            return;
        };
        var _r = (((_bits - (@:checkr _z ?? throw "null pointer dereference")._prec : go.GoUInt32) - (1u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt);
        var _rbit = ((@:checkr _z ?? throw "null pointer dereference")._mant._bit(_r) & (1u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L437"
        if (((_sbit == (0u32 : go.GoUInt)) && (((_rbit == (0u32 : go.GoUInt)) || ((@:checkr _z ?? throw "null pointer dereference")._mode == (0 : go._internal.math.big.Big_roundingmode.RoundingMode)) : Bool)) : Bool)) {
            _sbit = (@:checkr _z ?? throw "null pointer dereference")._mant._sticky(_r);
        };
        _sbit = (_sbit & ((1u32 : go.GoUInt)) : go.GoUInt);
        var _n = ((((@:checkr _z ?? throw "null pointer dereference")._prec + (31u32 : go.GoUInt32) : go.GoUInt32)) / (32u32 : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L444"
        if ((_m > _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L445"
            (@:checkr _z ?? throw "null pointer dereference")._mant.__copyTo__(((@:checkr _z ?? throw "null pointer dereference")._mant.__slice__((_m - _n : go.GoUInt32)) : go._internal.math.big.Big_t_nat.T_nat));
            (@:checkr _z ?? throw "null pointer dereference")._mant = ((@:checkr _z ?? throw "null pointer dereference")._mant.__slice__(0, _n) : go._internal.math.big.Big_t_nat.T_nat);
        };
        var _ntz = ((_n * (32u32 : go.GoUInt32) : go.GoUInt32) - (@:checkr _z ?? throw "null pointer dereference")._prec : go.GoUInt32);
        var _lsb = ((1u32 : go._internal.math.big.Big_word.Word) << _ntz : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L454"
        if ((_rbit | _sbit : go.GoUInt) != ((0u32 : go.GoUInt))) {
            var _inc = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L459"
            {
                final __value__ = (@:checkr _z ?? throw "null pointer dereference")._mode;
                if (__value__ == ((4 : go._internal.math.big.Big_roundingmode.RoundingMode))) {
                    _inc = (@:checkr _z ?? throw "null pointer dereference")._neg;
                } else if (__value__ == ((2 : go._internal.math.big.Big_roundingmode.RoundingMode))) {} else if (__value__ == ((0 : go._internal.math.big.Big_roundingmode.RoundingMode))) {
                    _inc = ((_rbit != (0u32 : go.GoUInt)) && (((_sbit != (0u32 : go.GoUInt)) || (((@:checkr _z ?? throw "null pointer dereference")._mant[(0 : go.GoInt)] & _lsb : go._internal.math.big.Big_word.Word) != (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) : Bool);
                } else if (__value__ == ((1 : go._internal.math.big.Big_roundingmode.RoundingMode))) {
                    _inc = _rbit != ((0u32 : go.GoUInt));
                } else if (__value__ == ((3 : go._internal.math.big.Big_roundingmode.RoundingMode))) {
                    _inc = true;
                } else if (__value__ == ((5 : go._internal.math.big.Big_roundingmode.RoundingMode))) {
                    _inc = !(@:checkr _z ?? throw "null pointer dereference")._neg;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L473"
                    throw new go.AnyInterface(("unreachable" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
            };
            (@:checkr _z ?? throw "null pointer dereference")._acc = go._internal.math.big.Big__makeacc._makeAcc(_inc != ((@:checkr _z ?? throw "null pointer dereference")._neg));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L481"
            if (_inc) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L483"
                if (go._internal.math.big.Big__addvw._addVW((@:checkr _z ?? throw "null pointer dereference")._mant, (@:checkr _z ?? throw "null pointer dereference")._mant, _lsb) != ((0u32 : go._internal.math.big.Big_word.Word))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L485"
                    if (((@:checkr _z ?? throw "null pointer dereference")._exp >= (2147483647 : go.GoInt32) : Bool)) {
                        (@:checkr _z ?? throw "null pointer dereference")._form = (2 : go._internal.math.big.Big_t_form.T_form);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L488"
                        return;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L490"
                    (@:checkr _z ?? throw "null pointer dereference")._exp++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L492"
                    go._internal.math.big.Big__shrvu._shrVU((@:checkr _z ?? throw "null pointer dereference")._mant, (@:checkr _z ?? throw "null pointer dereference")._mant, (1u32 : go.GoUInt));
                    {};
                    (@:checkr _z ?? throw "null pointer dereference")._mant[((_n - (1u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] = ((@:checkr _z ?? throw "null pointer dereference")._mant[((_n - (1u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)] | ((-2147483648u32 : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_word.Word);
                };
            };
        };
        (@:checkr _z ?? throw "null pointer dereference")._mant[(0 : go.GoInt)] = ((@:checkr _z ?? throw "null pointer dereference")._mant[(0 : go.GoInt)] & ((((_lsb - (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word)) ^ (-1i64 : go.GoInt32) : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L503"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L504"
            _z._validate();
        };
    }
    @:keep
    @:tdfield
    static public function _validate0( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoString {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L374"
        if ((@:checkr _x ?? throw "null pointer dereference")._form != ((1 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L375"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _m = ((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L378"
        if (_m == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L379"
            return ("nonzero finite number with empty mantissa" : go.GoString);
        };
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L382"
        if (((@:checkr _x ?? throw "null pointer dereference")._mant[(_m - (1 : go.GoInt) : go.GoInt)] & (-2147483648u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L383"
            return go._internal.fmt.Fmt_sprintf.sprintf(("msb not set in last word %#x of %s" : go.GoString), new go.AnyInterface((@:checkr _x ?? throw "null pointer dereference")._mant[(_m - (1 : go.GoInt) : go.GoInt)], new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_worddotword.__type__godot_internaldotmathdotbigdotBig_worddotWord)), new go.AnyInterface(_x.text((112 : go.GoUInt8), (0 : go.GoInt)), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L385"
        if ((@:checkr _x ?? throw "null pointer dereference")._prec == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L386"
            return ("zero precision finite number" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L388"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _validate( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):Void {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L364"
        if (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L366"
            throw new go.AnyInterface(("validate called but debugFloat is not set" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L368"
        {
            var _msg = (_x._validate0()?.__copy__() : go.GoString);
            if (_msg != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L369"
                throw new go.AnyInterface(_msg, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
    }
    @:keep
    @:tdfield
    static public function isInt( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):Bool {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L347"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L348"
            _x._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L351"
        if ((@:checkr _x ?? throw "null pointer dereference")._form != ((1 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L352"
            return (@:checkr _x ?? throw "null pointer dereference")._form == ((0 : go._internal.math.big.Big_t_form.T_form));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L355"
        if (((@:checkr _x ?? throw "null pointer dereference")._exp <= (0 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L356"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L359"
        return (((@:checkr _x ?? throw "null pointer dereference")._prec <= ((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoUInt32) : Bool) || (_x.minPrec() <= ((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoUInt) : Bool) : Bool);
    }
    @:keep
    @:tdfield
    static public function isInf( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):Bool {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L341"
        return (@:checkr _x ?? throw "null pointer dereference")._form == ((2 : go._internal.math.big.Big_t_form.T_form));
    }
    @:keep
    @:tdfield
    static public function signbit( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):Bool {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L336"
        return (@:checkr _x ?? throw "null pointer dereference")._neg;
    }
    @:keep
    @:tdfield
    static public function setMantExp( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _mant:go.Ref<go._internal.math.big.Big_float_.Float_>, _exp:go.GoInt):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L321"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L322"
            _z._validate();
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L323"
            _mant._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L325"
        _z.copy(_mant);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L327"
        if ((@:checkr _z ?? throw "null pointer dereference")._form == ((1 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L329"
            _z._setExpAndRound((((@:checkr _z ?? throw "null pointer dereference")._exp : go.GoInt64) + (_exp : go.GoInt64) : go.GoInt64), (0u32 : go.GoUInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L331"
        return _z;
    }
    @:keep
    @:tdfield
    static public function _setExpAndRound( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _exp:go.GoInt64, _sbit:go.GoUInt):Void {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L284"
        if ((_exp < (-2147483648i64 : go.GoInt64) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._acc = go._internal.math.big.Big__makeacc._makeAcc((@:checkr _z ?? throw "null pointer dereference")._neg);
            (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L288"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L291"
        if ((_exp > (2147483647i64 : go.GoInt64) : Bool)) {
            (@:checkr _z ?? throw "null pointer dereference")._acc = go._internal.math.big.Big__makeacc._makeAcc(!(@:checkr _z ?? throw "null pointer dereference")._neg);
            (@:checkr _z ?? throw "null pointer dereference")._form = (2 : go._internal.math.big.Big_t_form.T_form);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L295"
            return;
        };
        (@:checkr _z ?? throw "null pointer dereference")._form = (1 : go._internal.math.big.Big_t_form.T_form);
        (@:checkr _z ?? throw "null pointer dereference")._exp = (_exp : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L300"
        _z._round(_sbit);
    }
    @:keep
    @:tdfield
    static public function mantExp( _x:go.Ref<go._internal.math.big.Big_float_.Float_>, _mant:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        var _exp = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L268"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L269"
            _x._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L271"
        if ((@:checkr _x ?? throw "null pointer dereference")._form == ((1 : go._internal.math.big.Big_t_form.T_form))) {
            _exp = ((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L274"
        if (({
            final value = _mant;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L275"
            _mant.copy(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L276"
            if ((@:checkr _mant ?? throw "null pointer dereference")._form == ((1 : go._internal.math.big.Big_t_form.T_form))) {
                (@:checkr _mant ?? throw "null pointer dereference")._exp = (0 : go.GoInt32);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L280"
        return _exp;
    }
    @:keep
    @:tdfield
    static public function sign( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L240"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L241"
            _x._validate();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L243"
        if ((@:checkr _x ?? throw "null pointer dereference")._form == ((0 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L244"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L246"
        if ((@:checkr _x ?? throw "null pointer dereference")._neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L247"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L249"
        return (1 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function acc( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go._internal.math.big.Big_accuracy.Accuracy {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L231"
        return (@:checkr _x ?? throw "null pointer dereference")._acc;
    }
    @:keep
    @:tdfield
    static public function mode( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go._internal.math.big.Big_roundingmode.RoundingMode {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L224"
        return (@:checkr _x ?? throw "null pointer dereference")._mode;
    }
    @:keep
    @:tdfield
    static public function minPrec( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoUInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L216"
        if ((@:checkr _x ?? throw "null pointer dereference")._form != ((1 : go._internal.math.big.Big_t_form.T_form))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L217"
            return (0u32 : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L219"
        return ((((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoUInt) * (32u32 : go.GoUInt) : go.GoUInt) - (@:checkr _x ?? throw "null pointer dereference")._mant._trailingZeroBits() : go.GoUInt);
    }
    @:keep
    @:tdfield
    static public function prec( _x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoUInt {
        @:recv var _x:go.Ref<go._internal.math.big.Big_float_.Float_> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L209"
        return ((@:checkr _x ?? throw "null pointer dereference")._prec : go.GoUInt);
    }
    @:keep
    @:tdfield
    static public function setMode( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _mode:go._internal.math.big.Big_roundingmode.RoundingMode):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        (@:checkr _z ?? throw "null pointer dereference")._mode = _mode;
        (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L203"
        return _z;
    }
    @:keep
    @:tdfield
    static public function setPrec( _z:go.Ref<go._internal.math.big.Big_float_.Float_>, _prec:go.GoUInt):go.Ref<go._internal.math.big.Big_float_.Float_> {
        @:recv var _z:go.Ref<go._internal.math.big.Big_float_.Float_> = _z;
        (@:checkr _z ?? throw "null pointer dereference")._acc = (0 : go._internal.math.big.Big_accuracy.Accuracy);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L168"
        if (_prec == ((0u32 : go.GoUInt))) {
            (@:checkr _z ?? throw "null pointer dereference")._prec = (0u32 : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L170"
            if ((@:checkr _z ?? throw "null pointer dereference")._form == ((1 : go._internal.math.big.Big_t_form.T_form))) {
                (@:checkr _z ?? throw "null pointer dereference")._acc = go._internal.math.big.Big__makeacc._makeAcc((@:checkr _z ?? throw "null pointer dereference")._neg);
                (@:checkr _z ?? throw "null pointer dereference")._form = (0 : go._internal.math.big.Big_t_form.T_form);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L175"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L179"
        if ((_prec > (-1u32 : go.GoUInt) : Bool)) {
            _prec = (-1u32 : go.GoUInt);
        };
        var _old = ((@:checkr _z ?? throw "null pointer dereference")._prec : go.GoUInt32);
        (@:checkr _z ?? throw "null pointer dereference")._prec = (_prec : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L184"
        if (((@:checkr _z ?? throw "null pointer dereference")._prec < _old : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L185"
            _z._round((0u32 : go.GoUInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/float.go#L187"
        return _z;
    }
}
