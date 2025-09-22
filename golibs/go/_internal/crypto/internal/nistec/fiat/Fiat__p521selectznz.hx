package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p521Selectznz(_out1:go.Ref<go.GoArray<go.GoUInt64>>, _arg1:go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1, _arg2:go.Ref<go.GoArray<go.GoUInt64>>, _arg3:go.Ref<go.GoArray<go.GoUInt64>>):Void {
        var _x1:go.GoUInt64 = (0 : go.GoUInt64), _x1__pointer__ = go.Go.pointer(_x1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5153"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x1__pointer__, _arg1, _arg2[(0 : go.GoInt)], _arg3[(0 : go.GoInt)]);
        var _x2:go.GoUInt64 = (0 : go.GoUInt64), _x2__pointer__ = go.Go.pointer(_x2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5155"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x2__pointer__, _arg1, _arg2[(1 : go.GoInt)], _arg3[(1 : go.GoInt)]);
        var _x3:go.GoUInt64 = (0 : go.GoUInt64), _x3__pointer__ = go.Go.pointer(_x3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5157"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x3__pointer__, _arg1, _arg2[(2 : go.GoInt)], _arg3[(2 : go.GoInt)]);
        var _x4:go.GoUInt64 = (0 : go.GoUInt64), _x4__pointer__ = go.Go.pointer(_x4);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5159"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x4__pointer__, _arg1, _arg2[(3 : go.GoInt)], _arg3[(3 : go.GoInt)]);
        var _x5:go.GoUInt64 = (0 : go.GoUInt64), _x5__pointer__ = go.Go.pointer(_x5);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5161"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x5__pointer__, _arg1, _arg2[(4 : go.GoInt)], _arg3[(4 : go.GoInt)]);
        var _x6:go.GoUInt64 = (0 : go.GoUInt64), _x6__pointer__ = go.Go.pointer(_x6);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5163"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x6__pointer__, _arg1, _arg2[(5 : go.GoInt)], _arg3[(5 : go.GoInt)]);
        var _x7:go.GoUInt64 = (0 : go.GoUInt64), _x7__pointer__ = go.Go.pointer(_x7);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5165"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x7__pointer__, _arg1, _arg2[(6 : go.GoInt)], _arg3[(6 : go.GoInt)]);
        var _x8:go.GoUInt64 = (0 : go.GoUInt64), _x8__pointer__ = go.Go.pointer(_x8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5167"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x8__pointer__, _arg1, _arg2[(7 : go.GoInt)], _arg3[(7 : go.GoInt)]);
        var _x9:go.GoUInt64 = (0 : go.GoUInt64), _x9__pointer__ = go.Go.pointer(_x9);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5169"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x9__pointer__, _arg1, _arg2[(8 : go.GoInt)], _arg3[(8 : go.GoInt)]);
        _out1[(0 : go.GoInt)] = _x1;
        _out1[(1 : go.GoInt)] = _x2;
        _out1[(2 : go.GoInt)] = _x3;
        _out1[(3 : go.GoInt)] = _x4;
        _out1[(4 : go.GoInt)] = _x5;
        _out1[(5 : go.GoInt)] = _x6;
        _out1[(6 : go.GoInt)] = _x7;
        _out1[(7 : go.GoInt)] = _x8;
        _out1[(8 : go.GoInt)] = _x9;
    }
