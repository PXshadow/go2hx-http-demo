package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p521Add(_out1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>, _arg1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>, _arg2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>):Void {
        var _x1:go.GoUInt64 = (0 : go.GoUInt64);
        var _x2:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(0 : go.GoInt)], _arg2[(0 : go.GoInt)], (0i64 : go.GoUInt64));
            _x1 = @:tmpset0 __tmp__._0;
            _x2 = @:tmpset0 __tmp__._1;
        };
        var _x3:go.GoUInt64 = (0 : go.GoUInt64);
        var _x4:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(1 : go.GoInt)], _arg2[(1 : go.GoInt)], ((_x2 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x3 = @:tmpset0 __tmp__._0;
            _x4 = @:tmpset0 __tmp__._1;
        };
        var _x5:go.GoUInt64 = (0 : go.GoUInt64);
        var _x6:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(2 : go.GoInt)], _arg2[(2 : go.GoInt)], ((_x4 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x5 = @:tmpset0 __tmp__._0;
            _x6 = @:tmpset0 __tmp__._1;
        };
        var _x7:go.GoUInt64 = (0 : go.GoUInt64);
        var _x8:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(3 : go.GoInt)], _arg2[(3 : go.GoInt)], ((_x6 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x7 = @:tmpset0 __tmp__._0;
            _x8 = @:tmpset0 __tmp__._1;
        };
        var _x9:go.GoUInt64 = (0 : go.GoUInt64);
        var _x10:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(4 : go.GoInt)], _arg2[(4 : go.GoInt)], ((_x8 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x9 = @:tmpset0 __tmp__._0;
            _x10 = @:tmpset0 __tmp__._1;
        };
        var _x11:go.GoUInt64 = (0 : go.GoUInt64);
        var _x12:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(5 : go.GoInt)], _arg2[(5 : go.GoInt)], ((_x10 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x11 = @:tmpset0 __tmp__._0;
            _x12 = @:tmpset0 __tmp__._1;
        };
        var _x13:go.GoUInt64 = (0 : go.GoUInt64);
        var _x14:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(6 : go.GoInt)], _arg2[(6 : go.GoInt)], ((_x12 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x13 = @:tmpset0 __tmp__._0;
            _x14 = @:tmpset0 __tmp__._1;
        };
        var _x15:go.GoUInt64 = (0 : go.GoUInt64);
        var _x16:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(7 : go.GoInt)], _arg2[(7 : go.GoInt)], ((_x14 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x15 = @:tmpset0 __tmp__._0;
            _x16 = @:tmpset0 __tmp__._1;
        };
        var _x17:go.GoUInt64 = (0 : go.GoUInt64);
        var _x18:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(8 : go.GoInt)], _arg2[(8 : go.GoInt)], ((_x16 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x17 = @:tmpset0 __tmp__._0;
            _x18 = @:tmpset0 __tmp__._1;
        };
        var _x19:go.GoUInt64 = (0 : go.GoUInt64);
        var _x20:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x1, (-1i64 : go.GoUInt64), (0i64 : go.GoUInt64));
            _x19 = @:tmpset0 __tmp__._0;
            _x20 = @:tmpset0 __tmp__._1;
        };
        var _x21:go.GoUInt64 = (0 : go.GoUInt64);
        var _x22:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x3, (-1i64 : go.GoUInt64), ((_x20 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x21 = @:tmpset0 __tmp__._0;
            _x22 = @:tmpset0 __tmp__._1;
        };
        var _x23:go.GoUInt64 = (0 : go.GoUInt64);
        var _x24:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x5, (-1i64 : go.GoUInt64), ((_x22 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x23 = @:tmpset0 __tmp__._0;
            _x24 = @:tmpset0 __tmp__._1;
        };
        var _x25:go.GoUInt64 = (0 : go.GoUInt64);
        var _x26:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x7, (-1i64 : go.GoUInt64), ((_x24 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x25 = @:tmpset0 __tmp__._0;
            _x26 = @:tmpset0 __tmp__._1;
        };
        var _x27:go.GoUInt64 = (0 : go.GoUInt64);
        var _x28:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x9, (-1i64 : go.GoUInt64), ((_x26 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x27 = @:tmpset0 __tmp__._0;
            _x28 = @:tmpset0 __tmp__._1;
        };
        var _x29:go.GoUInt64 = (0 : go.GoUInt64);
        var _x30:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x11, (-1i64 : go.GoUInt64), ((_x28 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x29 = @:tmpset0 __tmp__._0;
            _x30 = @:tmpset0 __tmp__._1;
        };
        var _x31:go.GoUInt64 = (0 : go.GoUInt64);
        var _x32:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x13, (-1i64 : go.GoUInt64), ((_x30 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x31 = @:tmpset0 __tmp__._0;
            _x32 = @:tmpset0 __tmp__._1;
        };
        var _x33:go.GoUInt64 = (0 : go.GoUInt64);
        var _x34:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x15, (-1i64 : go.GoUInt64), ((_x32 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x33 = @:tmpset0 __tmp__._0;
            _x34 = @:tmpset0 __tmp__._1;
        };
        var _x35:go.GoUInt64 = (0 : go.GoUInt64);
        var _x36:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x17, (511i64 : go.GoUInt64), ((_x34 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x35 = @:tmpset0 __tmp__._0;
            _x36 = @:tmpset0 __tmp__._1;
        };
        var _x38:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(((_x18 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64), (0i64 : go.GoUInt64), ((_x36 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x38 = @:tmpset0 __tmp__._1;
        };
        var _x39:go.GoUInt64 = (0 : go.GoUInt64), _x39__pointer__ = go.Go.pointer(_x39);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L3193"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x39__pointer__, (_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x19, _x1);
        var _x40:go.GoUInt64 = (0 : go.GoUInt64), _x40__pointer__ = go.Go.pointer(_x40);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L3195"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x40__pointer__, (_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x21, _x3);
        var _x41:go.GoUInt64 = (0 : go.GoUInt64), _x41__pointer__ = go.Go.pointer(_x41);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L3197"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x41__pointer__, (_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x23, _x5);
        var _x42:go.GoUInt64 = (0 : go.GoUInt64), _x42__pointer__ = go.Go.pointer(_x42);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L3199"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x42__pointer__, (_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x25, _x7);
        var _x43:go.GoUInt64 = (0 : go.GoUInt64), _x43__pointer__ = go.Go.pointer(_x43);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L3201"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x43__pointer__, (_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x27, _x9);
        var _x44:go.GoUInt64 = (0 : go.GoUInt64), _x44__pointer__ = go.Go.pointer(_x44);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L3203"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x44__pointer__, (_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x29, _x11);
        var _x45:go.GoUInt64 = (0 : go.GoUInt64), _x45__pointer__ = go.Go.pointer(_x45);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L3205"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x45__pointer__, (_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x31, _x13);
        var _x46:go.GoUInt64 = (0 : go.GoUInt64), _x46__pointer__ = go.Go.pointer(_x46);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L3207"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x46__pointer__, (_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x33, _x15);
        var _x47:go.GoUInt64 = (0 : go.GoUInt64), _x47__pointer__ = go.Go.pointer(_x47);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L3209"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x47__pointer__, (_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x35, _x17);
        _out1[(0 : go.GoInt)] = _x39;
        _out1[(1 : go.GoInt)] = _x40;
        _out1[(2 : go.GoInt)] = _x41;
        _out1[(3 : go.GoInt)] = _x42;
        _out1[(4 : go.GoInt)] = _x43;
        _out1[(5 : go.GoInt)] = _x44;
        _out1[(6 : go.GoInt)] = _x45;
        _out1[(7 : go.GoInt)] = _x46;
        _out1[(8 : go.GoInt)] = _x47;
    }
