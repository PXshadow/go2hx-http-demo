package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
function _bePutUint32(_b:go.Slice<go.GoUInt8>, _v:go.GoUInt32):Void {
        _b[(3 : go.GoInt)];
        _b[(0 : go.GoInt)] = ((_v >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8);
        _b[(1 : go.GoInt)] = ((_v >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8);
        _b[(2 : go.GoInt)] = ((_v >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8);
        _b[(3 : go.GoInt)] = (_v : go.GoUInt8);
    }
