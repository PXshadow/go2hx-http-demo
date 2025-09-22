package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function _leUint16(_b:go.Slice<go.GoUInt8>):go.GoUInt16 {
        _b[(1 : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/leaf_alts.go#L47"
        return ((_b[(0 : go.GoInt)] : go.GoUInt16) | ((_b[(1 : go.GoInt)] : go.GoUInt16) << (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt16);
    }
