package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _fiatScalarAdd(_out1:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>, _arg1:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>, _arg2:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement>):Void {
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
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(1 : go.GoInt)], _arg2[(1 : go.GoInt)], ((_x2 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1) : go.GoUInt64));
            _x3 = @:tmpset0 __tmp__._0;
            _x4 = @:tmpset0 __tmp__._1;
        };
        var _x5:go.GoUInt64 = (0 : go.GoUInt64);
        var _x6:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(2 : go.GoInt)], _arg2[(2 : go.GoInt)], ((_x4 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1) : go.GoUInt64));
            _x5 = @:tmpset0 __tmp__._0;
            _x6 = @:tmpset0 __tmp__._1;
        };
        var _x7:go.GoUInt64 = (0 : go.GoUInt64);
        var _x8:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_arg1[(3 : go.GoInt)], _arg2[(3 : go.GoInt)], ((_x6 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1) : go.GoUInt64));
            _x7 = @:tmpset0 __tmp__._0;
            _x8 = @:tmpset0 __tmp__._1;
        };
        var _x9:go.GoUInt64 = (0 : go.GoUInt64);
        var _x10:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x1, (6346243789798364141i64 : go.GoUInt64), (0i64 : go.GoUInt64));
            _x9 = @:tmpset0 __tmp__._0;
            _x10 = @:tmpset0 __tmp__._1;
        };
        var _x11:go.GoUInt64 = (0 : go.GoUInt64);
        var _x12:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x3, (1503914060200516822i64 : go.GoUInt64), ((_x10 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1) : go.GoUInt64));
            _x11 = @:tmpset0 __tmp__._0;
            _x12 = @:tmpset0 __tmp__._1;
        };
        var _x13:go.GoUInt64 = (0 : go.GoUInt64);
        var _x14:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x5, (0i64 : go.GoUInt64), ((_x12 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1) : go.GoUInt64));
            _x13 = @:tmpset0 __tmp__._0;
            _x14 = @:tmpset0 __tmp__._1;
        };
        var _x15:go.GoUInt64 = (0 : go.GoUInt64);
        var _x16:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x7, (1152921504606846976i64 : go.GoUInt64), ((_x14 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1) : go.GoUInt64));
            _x15 = @:tmpset0 __tmp__._0;
            _x16 = @:tmpset0 __tmp__._1;
        };
        var _x18:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(((_x8 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1) : go.GoUInt64), (0i64 : go.GoUInt64), ((_x16 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1) : go.GoUInt64));
            _x18 = @:tmpset0 __tmp__._1;
        };
        var _x19:go.GoUInt64 = (0 : go.GoUInt64), _x19__pointer__ = go.Go.pointer(_x19);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar_fiat.go#L412"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalarcmovznzu64._fiatScalarCmovznzU64(_x19__pointer__, (_x18 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1), _x9, _x1);
        var _x20:go.GoUInt64 = (0 : go.GoUInt64), _x20__pointer__ = go.Go.pointer(_x20);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar_fiat.go#L414"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalarcmovznzu64._fiatScalarCmovznzU64(_x20__pointer__, (_x18 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1), _x11, _x3);
        var _x21:go.GoUInt64 = (0 : go.GoUInt64), _x21__pointer__ = go.Go.pointer(_x21);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar_fiat.go#L416"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalarcmovznzu64._fiatScalarCmovznzU64(_x21__pointer__, (_x18 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1), _x13, _x5);
        var _x22:go.GoUInt64 = (0 : go.GoUInt64), _x22__pointer__ = go.Go.pointer(_x22);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar_fiat.go#L418"
        go._internal.crypto.internal.edwards25519.Edwards25519__fiatscalarcmovznzu64._fiatScalarCmovznzU64(_x22__pointer__, (_x18 : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalaruint1.T_fiatScalarUint1), _x15, _x7);
        _out1[(0 : go.GoInt)] = _x19;
        _out1[(1 : go.GoInt)] = _x20;
        _out1[(2 : go.GoInt)] = _x21;
        _out1[(3 : go.GoInt)] = _x22;
    }
