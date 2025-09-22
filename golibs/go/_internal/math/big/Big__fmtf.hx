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
function _fmtF(_buf:go.Slice<go.GoUInt8>, _prec:go.GoInt, _d:go._internal.math.big.Big_t_decimal.T_decimal):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L290"
        if ((_d._exp > (0 : go.GoInt) : Bool)) {
            var _m = (go._internal.math.big.Big__min._min((_d._mant.length), _d._exp) : go.GoInt);
            _buf = (_buf.__append__(...((_d._mant.__slice__(0, _m) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L293"
            while ((_m < _d._exp : Bool)) {
                _buf = (_buf.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                _m++;
            };
        } else {
            _buf = (_buf.__append__((48 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L301"
        if ((_prec > (0 : go.GoInt) : Bool)) {
            _buf = (_buf.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L303"
            {
                var _i = (0 : go.GoInt);
                while ((_i < _prec : Bool)) {
                    _buf = (_buf.__append__(_d._at((_d._exp + _i : go.GoInt))) : go.Slice<go.GoUInt8>);
                    _i++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L308"
        return _buf;
    }
