package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _fmtX(_dst:go.Slice<go.GoUInt8>, _prec:go.GoInt, _fmt:go.GoUInt8, _neg:Bool, _mant:go.GoUInt64, _exp:go.GoInt, _flt:go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L491"
        if (_mant == ((0i64 : go.GoUInt64))) {
            _exp = (0 : go.GoInt);
        };
        _mant = (_mant << (((60u32 : go.GoUInt) - (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L497"
        while (((_mant != (0i64 : go.GoUInt64)) && ((_mant & (1152921504606846976i64 : go.GoUInt64) : go.GoUInt64) == (0i64 : go.GoUInt64)) : Bool)) {
            _mant = (_mant << ((1i64 : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L499"
            _exp--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L503"
        if (((_prec >= (0 : go.GoInt) : Bool) && (_prec < (15 : go.GoInt) : Bool) : Bool)) {
            var _shift = ((_prec * (4 : go.GoInt) : go.GoInt) : go.GoUInt);
            var _extra = (((_mant << _shift : go.GoUInt64)) & (1152921504606846975i64 : go.GoUInt64) : go.GoUInt64);
            _mant = (_mant >> (((60u32 : go.GoUInt) - _shift : go.GoUInt)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L507"
            if (((_extra | ((_mant & (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64) > (576460752303423488i64 : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L508"
                _mant++;
            };
            _mant = (_mant << (((60u32 : go.GoUInt) - _shift : go.GoUInt)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L511"
            if ((_mant & (2305843009213693952i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
                _mant = (_mant >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L514"
                _exp++;
            };
        };
        var _hex = (("0123456789abcdef" : go.GoString) : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L519"
        if (_fmt == ((88 : go.GoUInt8))) {
            _hex = ("0123456789ABCDEF" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L524"
        if (_neg) {
            _dst = (_dst.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        _dst = (_dst.__append__((48 : go.GoUInt8), _fmt, ((48 : go.GoUInt8) + ((((_mant >> (60i64 : go.GoUInt64) : go.GoUInt64)) & (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _mant = (_mant << ((4i64 : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L531"
        if (((_prec < (0 : go.GoInt) : Bool) && (_mant != (0i64 : go.GoUInt64)) : Bool)) {
            _dst = (_dst.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L533"
            while (_mant != ((0i64 : go.GoUInt64))) {
                _dst = (_dst.__append__(_hex[((((_mant >> (60i64 : go.GoUInt64) : go.GoUInt64)) & (15i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt)]) : go.Slice<go.GoUInt8>);
                _mant = (_mant << ((4i64 : go.GoUInt64)) : go.GoUInt64);
            };
        } else if ((_prec > (0 : go.GoInt) : Bool)) {
            _dst = (_dst.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L539"
            {
                var _i = (0 : go.GoInt);
                while ((_i < _prec : Bool)) {
                    _dst = (_dst.__append__(_hex[((((_mant >> (60i64 : go.GoUInt64) : go.GoUInt64)) & (15i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt)]) : go.Slice<go.GoUInt8>);
_mant = (_mant << ((4i64 : go.GoUInt64)) : go.GoUInt64);
                    _i++;
                };
            };
        };
        var _ch = ((80 : go.GoUInt8) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L547"
        if (_fmt == (go._internal.strconv.Strconv__lower._lower(_fmt))) {
            _ch = (112 : go.GoUInt8);
        };
        _dst = (_dst.__append__(_ch) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L551"
        if ((_exp < (0 : go.GoInt) : Bool)) {
            _ch = (45 : go.GoUInt8);
            _exp = -_exp;
        } else {
            _ch = (43 : go.GoUInt8);
        };
        _dst = (_dst.__append__(_ch) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L560"
        if ((_exp < (100 : go.GoInt) : Bool)) {
            _dst = (_dst.__append__((((_exp / (10 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8), (((_exp % (10 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        } else if ((_exp < (1000 : go.GoInt) : Bool)) {
            _dst = (_dst.__append__((((_exp / (100 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8), (((((_exp / (10 : go.GoInt) : go.GoInt)) % (10 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8), (((_exp % (10 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        } else {
            _dst = (_dst.__append__((((_exp / (1000 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8), ((((_exp / (100 : go.GoInt) : go.GoInt) : go.GoUInt8) % (10 : go.GoUInt8) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8), (((((_exp / (10 : go.GoInt) : go.GoInt)) % (10 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8), (((_exp % (10 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L569"
        return _dst;
    }
