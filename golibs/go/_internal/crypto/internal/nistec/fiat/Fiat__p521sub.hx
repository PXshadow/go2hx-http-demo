package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p521Sub(_out1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>, _arg1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>, _arg2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>):Void {
        var _x1:go.GoUInt64 = (0 : go.GoUInt64);
        var _x2:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_arg1[(0 : go.GoInt)], _arg2[(0 : go.GoInt)], (0i64 : go.GoUInt64));
            _x1 = @:tmpset0 __tmp__._0;
            _x2 = @:tmpset0 __tmp__._1;
        };
        var _x3:go.GoUInt64 = (0 : go.GoUInt64);
        var _x4:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_arg1[(1 : go.GoInt)], _arg2[(1 : go.GoInt)], ((_x2 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x3 = @:tmpset0 __tmp__._0;
            _x4 = @:tmpset0 __tmp__._1;
        };
        var _x5:go.GoUInt64 = (0 : go.GoUInt64);
        var _x6:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_arg1[(2 : go.GoInt)], _arg2[(2 : go.GoInt)], ((_x4 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x5 = @:tmpset0 __tmp__._0;
            _x6 = @:tmpset0 __tmp__._1;
        };
        var _x7:go.GoUInt64 = (0 : go.GoUInt64);
        var _x8:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_arg1[(3 : go.GoInt)], _arg2[(3 : go.GoInt)], ((_x6 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x7 = @:tmpset0 __tmp__._0;
            _x8 = @:tmpset0 __tmp__._1;
        };
        var _x9:go.GoUInt64 = (0 : go.GoUInt64);
        var _x10:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_arg1[(4 : go.GoInt)], _arg2[(4 : go.GoInt)], ((_x8 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x9 = @:tmpset0 __tmp__._0;
            _x10 = @:tmpset0 __tmp__._1;
        };
        var _x11:go.GoUInt64 = (0 : go.GoUInt64);
        var _x12:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_arg1[(5 : go.GoInt)], _arg2[(5 : go.GoInt)], ((_x10 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x11 = @:tmpset0 __tmp__._0;
            _x12 = @:tmpset0 __tmp__._1;
        };
        var _x13:go.GoUInt64 = (0 : go.GoUInt64);
        var _x14:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_arg1[(6 : go.GoInt)], _arg2[(6 : go.GoInt)], ((_x12 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x13 = @:tmpset0 __tmp__._0;
            _x14 = @:tmpset0 __tmp__._1;
        };
        var _x15:go.GoUInt64 = (0 : go.GoUInt64);
        var _x16:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_arg1[(7 : go.GoInt)], _arg2[(7 : go.GoInt)], ((_x14 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x15 = @:tmpset0 __tmp__._0;
            _x16 = @:tmpset0 __tmp__._1;
        };
        var _x17:go.GoUInt64 = (0 : go.GoUInt64);
        var _x18:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_arg1[(8 : go.GoInt)], _arg2[(8 : go.GoInt)], ((_x16 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x17 = @:tmpset0 __tmp__._0;
            _x18 = @:tmpset0 __tmp__._1;
        };
        var _x19:go.GoUInt64 = (0 : go.GoUInt64), _x19__pointer__ = go.Go.pointer(_x19);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L3261"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x19__pointer__, (_x18 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), (0i64 : go.GoUInt64), (-1i64 : go.GoUInt64));
        var _x20:go.GoUInt64 = (0 : go.GoUInt64);
        var _x21:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x1, _x19, (0i64 : go.GoUInt64));
            _x20 = @:tmpset0 __tmp__._0;
            _x21 = @:tmpset0 __tmp__._1;
        };
        var _x22:go.GoUInt64 = (0 : go.GoUInt64);
        var _x23:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x3, _x19, ((_x21 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x22 = @:tmpset0 __tmp__._0;
            _x23 = @:tmpset0 __tmp__._1;
        };
        var _x24:go.GoUInt64 = (0 : go.GoUInt64);
        var _x25:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x5, _x19, ((_x23 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x24 = @:tmpset0 __tmp__._0;
            _x25 = @:tmpset0 __tmp__._1;
        };
        var _x26:go.GoUInt64 = (0 : go.GoUInt64);
        var _x27:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x7, _x19, ((_x25 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x26 = @:tmpset0 __tmp__._0;
            _x27 = @:tmpset0 __tmp__._1;
        };
        var _x28:go.GoUInt64 = (0 : go.GoUInt64);
        var _x29:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x9, _x19, ((_x27 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x28 = @:tmpset0 __tmp__._0;
            _x29 = @:tmpset0 __tmp__._1;
        };
        var _x30:go.GoUInt64 = (0 : go.GoUInt64);
        var _x31:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x11, _x19, ((_x29 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x30 = @:tmpset0 __tmp__._0;
            _x31 = @:tmpset0 __tmp__._1;
        };
        var _x32:go.GoUInt64 = (0 : go.GoUInt64);
        var _x33:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x13, _x19, ((_x31 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x32 = @:tmpset0 __tmp__._0;
            _x33 = @:tmpset0 __tmp__._1;
        };
        var _x34:go.GoUInt64 = (0 : go.GoUInt64);
        var _x35:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x15, _x19, ((_x33 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x34 = @:tmpset0 __tmp__._0;
            _x35 = @:tmpset0 __tmp__._1;
        };
        var _x36:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x17, ((_x19 & (511i64 : go.GoUInt64) : go.GoUInt64)), ((_x35 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x36 = @:tmpset0 __tmp__._0;
        };
        _out1[(0 : go.GoInt)] = _x20;
        _out1[(1 : go.GoInt)] = _x22;
        _out1[(2 : go.GoInt)] = _x24;
        _out1[(3 : go.GoInt)] = _x26;
        _out1[(4 : go.GoInt)] = _x28;
        _out1[(5 : go.GoInt)] = _x30;
        _out1[(6 : go.GoInt)] = _x32;
        _out1[(7 : go.GoInt)] = _x34;
        _out1[(8 : go.GoInt)] = _x36;
    }
