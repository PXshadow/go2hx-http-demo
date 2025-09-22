package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _fmtE(_dst:go.Slice<go.GoUInt8>, _neg:Bool, _d:go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice, _prec:go.GoInt, _fmt:go.GoUInt8):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L381"
        if (_neg) {
            _dst = (_dst.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        var _ch = ((48 : go.GoUInt8) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L387"
        if (_d._nd != ((0 : go.GoInt))) {
            _ch = _d._d[(0 : go.GoInt)];
        };
        _dst = (_dst.__append__(_ch) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L393"
        if ((_prec > (0 : go.GoInt) : Bool)) {
            _dst = (_dst.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            var _i = (1 : go.GoInt);
            var _m = (go._internal.strconv.Strconv__min._min(_d._nd, (_prec + (1 : go.GoInt) : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L397"
            if ((_i < _m : Bool)) {
                _dst = (_dst.__append__(...((_d._d.__slice__(_i, _m) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                _i = _m;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L401"
            while ((_i <= _prec : Bool)) {
                _dst = (_dst.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                _i++;
            };
        };
        _dst = (_dst.__append__(_fmt) : go.Slice<go.GoUInt8>);
        var _exp = (_d._dp - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L409"
        if (_d._nd == ((0 : go.GoInt))) {
            _exp = (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L412"
        if ((_exp < (0 : go.GoInt) : Bool)) {
            _ch = (45 : go.GoUInt8);
            _exp = -_exp;
        } else {
            _ch = (43 : go.GoUInt8);
        };
        _dst = (_dst.__append__(_ch) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L421"
        if ((_exp < (10 : go.GoInt) : Bool)) {
            _dst = (_dst.__append__((48 : go.GoUInt8), ((_exp : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        } else if ((_exp < (100 : go.GoInt) : Bool)) {
            _dst = (_dst.__append__((((_exp / (10 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8), (((_exp % (10 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        } else {
            _dst = (_dst.__append__((((_exp / (100 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8), ((((_exp / (10 : go.GoInt) : go.GoInt) : go.GoUInt8) % (10 : go.GoUInt8) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8), (((_exp % (10 : go.GoInt) : go.GoInt) : go.GoUInt8) + (48 : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L430"
        return _dst;
    }
