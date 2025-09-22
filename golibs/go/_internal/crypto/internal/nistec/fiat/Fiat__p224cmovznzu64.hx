package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p224CmovznzU64(_out1:go.Pointer<go.GoUInt64>, _arg1:go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1, _arg2:go.GoUInt64, _arg3:go.GoUInt64):Void {
        var _x1 = (((_arg1 : go.GoUInt64) * (-1i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x2 = ((((_x1 & _arg3 : go.GoUInt64)) | ((((-1 ^ _x1)) & _arg2 : go.GoUInt64)) : go.GoUInt64) : go.GoUInt64);
        _out1.value = _x2;
    }
