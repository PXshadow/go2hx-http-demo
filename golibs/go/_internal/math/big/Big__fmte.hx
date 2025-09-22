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
function _fmtE(_buf:go.Slice<go.GoUInt8>, _fmt:go.GoUInt8, _prec:go.GoInt, _d:go._internal.math.big.Big_t_decimal.T_decimal):go.Slice<go.GoUInt8> {
        var _ch = ((48 : go.GoUInt8) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L247"
        if (((_d._mant.length) > (0 : go.GoInt) : Bool)) {
            _ch = _d._mant[(0 : go.GoInt)];
        };
        _buf = (_buf.__append__(_ch) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L253"
        if ((_prec > (0 : go.GoInt) : Bool)) {
            _buf = (_buf.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            var _i = (1 : go.GoInt);
            var _m = (go._internal.math.big.Big__min._min((_d._mant.length), (_prec + (1 : go.GoInt) : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L257"
            if ((_i < _m : Bool)) {
                _buf = (_buf.__append__(...((_d._mant.__slice__(_i, _m) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                _i = _m;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L261"
            while ((_i <= _prec : Bool)) {
                _buf = (_buf.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                _i++;
            };
        };
        _buf = (_buf.__append__(_fmt) : go.Slice<go.GoUInt8>);
        var _exp:go.GoInt64 = (0 : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L269"
        if (((_d._mant.length) > (0 : go.GoInt) : Bool)) {
            _exp = ((_d._exp : go.GoInt64) - (1i64 : go.GoInt64) : go.GoInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L272"
        if ((_exp < (0i64 : go.GoInt64) : Bool)) {
            _ch = (45 : go.GoUInt8);
            _exp = -_exp;
        } else {
            _ch = (43 : go.GoUInt8);
        };
        _buf = (_buf.__append__(_ch) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L281"
        if ((_exp < (10i64 : go.GoInt64) : Bool)) {
            _buf = (_buf.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L284"
        return go._internal.strconv.Strconv_appendint.appendInt(_buf, _exp, (10 : go.GoInt));
    }
