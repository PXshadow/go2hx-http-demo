package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function _appendHexPad(_b:go.Slice<go.GoUInt8>, _x:go.GoUInt16):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/netip.go#L833"
        return (_b.__append__(("0123456789abcdef" : go.GoString)[((_x >> (12i64 : go.GoUInt64) : go.GoUInt16) : go.GoInt)], ("0123456789abcdef" : go.GoString)[(((_x >> (8i64 : go.GoUInt64) : go.GoUInt16) & (15 : go.GoUInt16) : go.GoUInt16) : go.GoInt)], ("0123456789abcdef" : go.GoString)[(((_x >> (4i64 : go.GoUInt64) : go.GoUInt16) & (15 : go.GoUInt16) : go.GoUInt16) : go.GoInt)], ("0123456789abcdef" : go.GoString)[((_x & (15 : go.GoUInt16) : go.GoUInt16) : go.GoInt)]) : go.Slice<go.GoUInt8>);
    }
