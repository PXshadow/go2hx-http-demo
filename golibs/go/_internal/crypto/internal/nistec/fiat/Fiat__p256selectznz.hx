package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p256Selectznz(_out1:go.Ref<go.GoArray<go.GoUInt64>>, _arg1:go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1, _arg2:go.Ref<go.GoArray<go.GoUInt64>>, _arg3:go.Ref<go.GoArray<go.GoUInt64>>):Void {
        var _x1:go.GoUInt64 = (0 : go.GoUInt64), _x1__pointer__ = go.Go.pointer(_x1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_fiat64.go#L1192"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256cmovznzu64._p256CmovznzU64(_x1__pointer__, _arg1, _arg2[(0 : go.GoInt)], _arg3[(0 : go.GoInt)]);
        var _x2:go.GoUInt64 = (0 : go.GoUInt64), _x2__pointer__ = go.Go.pointer(_x2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_fiat64.go#L1194"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256cmovznzu64._p256CmovznzU64(_x2__pointer__, _arg1, _arg2[(1 : go.GoInt)], _arg3[(1 : go.GoInt)]);
        var _x3:go.GoUInt64 = (0 : go.GoUInt64), _x3__pointer__ = go.Go.pointer(_x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_fiat64.go#L1196"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256cmovznzu64._p256CmovznzU64(_x3__pointer__, _arg1, _arg2[(2 : go.GoInt)], _arg3[(2 : go.GoInt)]);
        var _x4:go.GoUInt64 = (0 : go.GoUInt64), _x4__pointer__ = go.Go.pointer(_x4);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_fiat64.go#L1198"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256cmovznzu64._p256CmovznzU64(_x4__pointer__, _arg1, _arg2[(3 : go.GoInt)], _arg3[(3 : go.GoInt)]);
        _out1[(0 : go.GoInt)] = _x1;
        _out1[(1 : go.GoInt)] = _x2;
        _out1[(2 : go.GoInt)] = _x3;
        _out1[(3 : go.GoInt)] = _x4;
    }
