package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _fmtF(_dst:go.Slice<go.GoUInt8>, _neg:Bool, _d:go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice, _prec:go.GoInt):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L436"
        if (_neg) {
            _dst = (_dst.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L441"
        if ((_d._dp > (0 : go.GoInt) : Bool)) {
            var _m = (go._internal.strconv.Strconv__min._min(_d._nd, _d._dp) : go.GoInt);
            _dst = (_dst.__append__(...((_d._d.__slice__(0, _m) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L444"
            while ((_m < _d._dp : Bool)) {
                _dst = (_dst.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                _m++;
            };
        } else {
            _dst = (_dst.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L452"
        if ((_prec > (0 : go.GoInt) : Bool)) {
            _dst = (_dst.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L454"
            {
                var _i = (0 : go.GoInt);
                while ((_i < _prec : Bool)) {
                    var _ch = ((48 : go.GoUInt8) : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L456"
                    {
                        var _j = (_d._dp + _i : go.GoInt);
                        if ((((0 : go.GoInt) <= _j : Bool) && (_j < _d._nd : Bool) : Bool)) {
                            _ch = _d._d[(_j : go.GoInt)];
                        };
                    };
_dst = (_dst.__append__(_ch) : go.Slice<go.GoUInt8>);
                    _i++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L463"
        return _dst;
    }
