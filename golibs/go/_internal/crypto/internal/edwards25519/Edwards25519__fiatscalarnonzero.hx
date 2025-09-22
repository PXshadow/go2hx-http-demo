package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _fiatScalarNonzero(_out1:go.Pointer<go.GoUInt64>, _arg1:go.Ref<go.GoArray<go.GoUInt64>>):Void {
        var _x1 = ((_arg1[(0 : go.GoInt)] | ((_arg1[(1 : go.GoInt)] | ((_arg1[(2 : go.GoInt)] | _arg1[(3 : go.GoInt)] : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64) : go.GoUInt64);
        _out1.value = _x1;
    }
