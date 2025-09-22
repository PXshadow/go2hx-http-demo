package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p384Selectznz(_out1:go.Ref<go.GoArray<go.GoUInt64>>, _arg1:go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1, _arg2:go.Ref<go.GoArray<go.GoUInt64>>, _arg3:go.Ref<go.GoArray<go.GoUInt64>>):Void {
        var _x1:go.GoUInt64 = (0 : go.GoUInt64), _x1__pointer__ = go.Go.pointer(_x1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2744"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x1__pointer__, _arg1, _arg2[(0 : go.GoInt)], _arg3[(0 : go.GoInt)]);
        var _x2:go.GoUInt64 = (0 : go.GoUInt64), _x2__pointer__ = go.Go.pointer(_x2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2746"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x2__pointer__, _arg1, _arg2[(1 : go.GoInt)], _arg3[(1 : go.GoInt)]);
        var _x3:go.GoUInt64 = (0 : go.GoUInt64), _x3__pointer__ = go.Go.pointer(_x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2748"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x3__pointer__, _arg1, _arg2[(2 : go.GoInt)], _arg3[(2 : go.GoInt)]);
        var _x4:go.GoUInt64 = (0 : go.GoUInt64), _x4__pointer__ = go.Go.pointer(_x4);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2750"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x4__pointer__, _arg1, _arg2[(3 : go.GoInt)], _arg3[(3 : go.GoInt)]);
        var _x5:go.GoUInt64 = (0 : go.GoUInt64), _x5__pointer__ = go.Go.pointer(_x5);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2752"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x5__pointer__, _arg1, _arg2[(4 : go.GoInt)], _arg3[(4 : go.GoInt)]);
        var _x6:go.GoUInt64 = (0 : go.GoUInt64), _x6__pointer__ = go.Go.pointer(_x6);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2754"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x6__pointer__, _arg1, _arg2[(5 : go.GoInt)], _arg3[(5 : go.GoInt)]);
        _out1[(0 : go.GoInt)] = _x1;
        _out1[(1 : go.GoInt)] = _x2;
        _out1[(2 : go.GoInt)] = _x3;
        _out1[(3 : go.GoInt)] = _x4;
        _out1[(4 : go.GoInt)] = _x5;
        _out1[(5 : go.GoInt)] = _x6;
    }
