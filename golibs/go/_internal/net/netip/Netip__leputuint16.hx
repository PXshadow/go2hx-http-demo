package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function _lePutUint16(_b:go.Slice<go.GoUInt8>, _v:go.GoUInt16):Void {
        _b[(1 : go.GoInt)];
        _b[(0 : go.GoInt)] = (_v : go.GoUInt8);
        _b[(1 : go.GoInt)] = ((_v >> (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt8);
    }
