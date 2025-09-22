package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _fmtB(_dst:go.Slice<go.GoUInt8>, _neg:Bool, _mant:go.GoUInt64, _exp:go.GoInt, _flt:go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L469"
        if (_neg) {
            _dst = (_dst.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        {
            var __tmp__ = go._internal.strconv.Strconv__formatbits._formatBits(_dst, _mant, (10 : go.GoInt), false, true);
            _dst = @:tmpset0 __tmp__._0;
        };
        _dst = (_dst.__append__((112 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _exp = (_exp - (((@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L481"
        if ((_exp >= (0 : go.GoInt) : Bool)) {
            _dst = (_dst.__append__((43 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        {
            var __tmp__ = go._internal.strconv.Strconv__formatbits._formatBits(_dst, (_exp : go.GoUInt64), (10 : go.GoInt), (_exp < (0 : go.GoInt) : Bool), true);
            _dst = @:tmpset0 __tmp__._0;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L486"
        return _dst;
    }
