package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function _appendDecimal(_b:go.Slice<go.GoUInt8>, _x:go.GoUInt8):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L805"
        if ((_x >= (100 : go.GoUInt8) : Bool)) {
            _b = (_b.__append__(("0123456789abcdef" : go.GoString)[((_x / (100 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L808"
        if ((_x >= (10 : go.GoUInt8) : Bool)) {
            _b = (_b.__append__(("0123456789abcdef" : go.GoString)[(((_x / (10 : go.GoUInt8) : go.GoUInt8) % (10 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L811"
        return (_b.__append__(("0123456789abcdef" : go.GoString)[((_x % (10 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]) : go.Slice<go.GoUInt8>);
    }
