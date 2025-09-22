package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p384Mul(_out1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>, _arg1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>, _arg2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>):Void {
        var _x1 = (_arg1[(1 : go.GoInt)] : go.GoUInt64);
        var _x2 = (_arg1[(2 : go.GoInt)] : go.GoUInt64);
        var _x3 = (_arg1[(3 : go.GoInt)] : go.GoUInt64);
        var _x4 = (_arg1[(4 : go.GoInt)] : go.GoUInt64);
        var _x5 = (_arg1[(5 : go.GoInt)] : go.GoUInt64);
        var _x6 = (_arg1[(0 : go.GoInt)] : go.GoUInt64);
        var _x7:go.GoUInt64 = (0 : go.GoUInt64);
        var _x8:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(5 : go.GoInt)]);
            _x8 = @:tmpset0 __tmp__._0;
            _x7 = @:tmpset0 __tmp__._1;
        };
        var _x9:go.GoUInt64 = (0 : go.GoUInt64);
        var _x10:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(4 : go.GoInt)]);
            _x10 = @:tmpset0 __tmp__._0;
            _x9 = @:tmpset0 __tmp__._1;
        };
        var _x11:go.GoUInt64 = (0 : go.GoUInt64);
        var _x12:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(3 : go.GoInt)]);
            _x12 = @:tmpset0 __tmp__._0;
            _x11 = @:tmpset0 __tmp__._1;
        };
        var _x13:go.GoUInt64 = (0 : go.GoUInt64);
        var _x14:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(2 : go.GoInt)]);
            _x14 = @:tmpset0 __tmp__._0;
            _x13 = @:tmpset0 __tmp__._1;
        };
        var _x15:go.GoUInt64 = (0 : go.GoUInt64);
        var _x16:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(1 : go.GoInt)]);
            _x16 = @:tmpset0 __tmp__._0;
            _x15 = @:tmpset0 __tmp__._1;
        };
        var _x17:go.GoUInt64 = (0 : go.GoUInt64);
        var _x18:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(0 : go.GoInt)]);
            _x18 = @:tmpset0 __tmp__._0;
            _x17 = @:tmpset0 __tmp__._1;
        };
        var _x19:go.GoUInt64 = (0 : go.GoUInt64);
        var _x20:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x18, _x15, (0i64 : go.GoUInt64));
            _x19 = @:tmpset0 __tmp__._0;
            _x20 = @:tmpset0 __tmp__._1;
        };
        var _x21:go.GoUInt64 = (0 : go.GoUInt64);
        var _x22:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x16, _x13, ((_x20 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x21 = @:tmpset0 __tmp__._0;
            _x22 = @:tmpset0 __tmp__._1;
        };
        var _x23:go.GoUInt64 = (0 : go.GoUInt64);
        var _x24:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x14, _x11, ((_x22 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x23 = @:tmpset0 __tmp__._0;
            _x24 = @:tmpset0 __tmp__._1;
        };
        var _x25:go.GoUInt64 = (0 : go.GoUInt64);
        var _x26:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x12, _x9, ((_x24 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x25 = @:tmpset0 __tmp__._0;
            _x26 = @:tmpset0 __tmp__._1;
        };
        var _x27:go.GoUInt64 = (0 : go.GoUInt64);
        var _x28:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x10, _x7, ((_x26 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x27 = @:tmpset0 __tmp__._0;
            _x28 = @:tmpset0 __tmp__._1;
        };
        var _x29 = ((((_x28 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x8 : go.GoUInt64) : go.GoUInt64);
        var _x30:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x17, (4294967297i64 : go.GoUInt64));
            _x30 = @:tmpset0 __tmp__._1;
        };
        var _x32:go.GoUInt64 = (0 : go.GoUInt64);
        var _x33:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x30, (-1i64 : go.GoUInt64));
            _x33 = @:tmpset0 __tmp__._0;
            _x32 = @:tmpset0 __tmp__._1;
        };
        var _x34:go.GoUInt64 = (0 : go.GoUInt64);
        var _x35:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x30, (-1i64 : go.GoUInt64));
            _x35 = @:tmpset0 __tmp__._0;
            _x34 = @:tmpset0 __tmp__._1;
        };
        var _x36:go.GoUInt64 = (0 : go.GoUInt64);
        var _x37:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x30, (-1i64 : go.GoUInt64));
            _x37 = @:tmpset0 __tmp__._0;
            _x36 = @:tmpset0 __tmp__._1;
        };
        var _x38:go.GoUInt64 = (0 : go.GoUInt64);
        var _x39:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x30, (-2i64 : go.GoUInt64));
            _x39 = @:tmpset0 __tmp__._0;
            _x38 = @:tmpset0 __tmp__._1;
        };
        var _x40:go.GoUInt64 = (0 : go.GoUInt64);
        var _x41:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x30, (-4294967296i64 : go.GoUInt64));
            _x41 = @:tmpset0 __tmp__._0;
            _x40 = @:tmpset0 __tmp__._1;
        };
        var _x42:go.GoUInt64 = (0 : go.GoUInt64);
        var _x43:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x30, (4294967295i64 : go.GoUInt64));
            _x43 = @:tmpset0 __tmp__._0;
            _x42 = @:tmpset0 __tmp__._1;
        };
        var _x44:go.GoUInt64 = (0 : go.GoUInt64);
        var _x45:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x43, _x40, (0i64 : go.GoUInt64));
            _x44 = @:tmpset0 __tmp__._0;
            _x45 = @:tmpset0 __tmp__._1;
        };
        var _x46:go.GoUInt64 = (0 : go.GoUInt64);
        var _x47:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x41, _x38, ((_x45 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x46 = @:tmpset0 __tmp__._0;
            _x47 = @:tmpset0 __tmp__._1;
        };
        var _x48:go.GoUInt64 = (0 : go.GoUInt64);
        var _x49:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x39, _x36, ((_x47 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x48 = @:tmpset0 __tmp__._0;
            _x49 = @:tmpset0 __tmp__._1;
        };
        var _x50:go.GoUInt64 = (0 : go.GoUInt64);
        var _x51:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x37, _x34, ((_x49 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x50 = @:tmpset0 __tmp__._0;
            _x51 = @:tmpset0 __tmp__._1;
        };
        var _x52:go.GoUInt64 = (0 : go.GoUInt64);
        var _x53:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x35, _x32, ((_x51 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x52 = @:tmpset0 __tmp__._0;
            _x53 = @:tmpset0 __tmp__._1;
        };
        var _x54 = ((((_x53 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x33 : go.GoUInt64) : go.GoUInt64);
        var _x56:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x17, _x42, (0i64 : go.GoUInt64));
            _x56 = @:tmpset0 __tmp__._1;
        };
        var _x57:go.GoUInt64 = (0 : go.GoUInt64);
        var _x58:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x19, _x44, ((_x56 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x57 = @:tmpset0 __tmp__._0;
            _x58 = @:tmpset0 __tmp__._1;
        };
        var _x59:go.GoUInt64 = (0 : go.GoUInt64);
        var _x60:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x21, _x46, ((_x58 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x59 = @:tmpset0 __tmp__._0;
            _x60 = @:tmpset0 __tmp__._1;
        };
        var _x61:go.GoUInt64 = (0 : go.GoUInt64);
        var _x62:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x23, _x48, ((_x60 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x61 = @:tmpset0 __tmp__._0;
            _x62 = @:tmpset0 __tmp__._1;
        };
        var _x63:go.GoUInt64 = (0 : go.GoUInt64);
        var _x64:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x25, _x50, ((_x62 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x63 = @:tmpset0 __tmp__._0;
            _x64 = @:tmpset0 __tmp__._1;
        };
        var _x65:go.GoUInt64 = (0 : go.GoUInt64);
        var _x66:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x27, _x52, ((_x64 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x65 = @:tmpset0 __tmp__._0;
            _x66 = @:tmpset0 __tmp__._1;
        };
        var _x67:go.GoUInt64 = (0 : go.GoUInt64);
        var _x68:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x29, _x54, ((_x66 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x67 = @:tmpset0 __tmp__._0;
            _x68 = @:tmpset0 __tmp__._1;
        };
        var _x69:go.GoUInt64 = (0 : go.GoUInt64);
        var _x70:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(5 : go.GoInt)]);
            _x70 = @:tmpset0 __tmp__._0;
            _x69 = @:tmpset0 __tmp__._1;
        };
        var _x71:go.GoUInt64 = (0 : go.GoUInt64);
        var _x72:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(4 : go.GoInt)]);
            _x72 = @:tmpset0 __tmp__._0;
            _x71 = @:tmpset0 __tmp__._1;
        };
        var _x73:go.GoUInt64 = (0 : go.GoUInt64);
        var _x74:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(3 : go.GoInt)]);
            _x74 = @:tmpset0 __tmp__._0;
            _x73 = @:tmpset0 __tmp__._1;
        };
        var _x75:go.GoUInt64 = (0 : go.GoUInt64);
        var _x76:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(2 : go.GoInt)]);
            _x76 = @:tmpset0 __tmp__._0;
            _x75 = @:tmpset0 __tmp__._1;
        };
        var _x77:go.GoUInt64 = (0 : go.GoUInt64);
        var _x78:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(1 : go.GoInt)]);
            _x78 = @:tmpset0 __tmp__._0;
            _x77 = @:tmpset0 __tmp__._1;
        };
        var _x79:go.GoUInt64 = (0 : go.GoUInt64);
        var _x80:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(0 : go.GoInt)]);
            _x80 = @:tmpset0 __tmp__._0;
            _x79 = @:tmpset0 __tmp__._1;
        };
        var _x81:go.GoUInt64 = (0 : go.GoUInt64);
        var _x82:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x80, _x77, (0i64 : go.GoUInt64));
            _x81 = @:tmpset0 __tmp__._0;
            _x82 = @:tmpset0 __tmp__._1;
        };
        var _x83:go.GoUInt64 = (0 : go.GoUInt64);
        var _x84:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x78, _x75, ((_x82 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x83 = @:tmpset0 __tmp__._0;
            _x84 = @:tmpset0 __tmp__._1;
        };
        var _x85:go.GoUInt64 = (0 : go.GoUInt64);
        var _x86:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x76, _x73, ((_x84 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x85 = @:tmpset0 __tmp__._0;
            _x86 = @:tmpset0 __tmp__._1;
        };
        var _x87:go.GoUInt64 = (0 : go.GoUInt64);
        var _x88:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x74, _x71, ((_x86 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x87 = @:tmpset0 __tmp__._0;
            _x88 = @:tmpset0 __tmp__._1;
        };
        var _x89:go.GoUInt64 = (0 : go.GoUInt64);
        var _x90:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x72, _x69, ((_x88 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x89 = @:tmpset0 __tmp__._0;
            _x90 = @:tmpset0 __tmp__._1;
        };
        var _x91 = ((((_x90 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x70 : go.GoUInt64) : go.GoUInt64);
        var _x92:go.GoUInt64 = (0 : go.GoUInt64);
        var _x93:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x57, _x79, (0i64 : go.GoUInt64));
            _x92 = @:tmpset0 __tmp__._0;
            _x93 = @:tmpset0 __tmp__._1;
        };
        var _x94:go.GoUInt64 = (0 : go.GoUInt64);
        var _x95:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x59, _x81, ((_x93 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x94 = @:tmpset0 __tmp__._0;
            _x95 = @:tmpset0 __tmp__._1;
        };
        var _x96:go.GoUInt64 = (0 : go.GoUInt64);
        var _x97:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x61, _x83, ((_x95 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x96 = @:tmpset0 __tmp__._0;
            _x97 = @:tmpset0 __tmp__._1;
        };
        var _x98:go.GoUInt64 = (0 : go.GoUInt64);
        var _x99:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x63, _x85, ((_x97 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x98 = @:tmpset0 __tmp__._0;
            _x99 = @:tmpset0 __tmp__._1;
        };
        var _x100:go.GoUInt64 = (0 : go.GoUInt64);
        var _x101:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x65, _x87, ((_x99 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x100 = @:tmpset0 __tmp__._0;
            _x101 = @:tmpset0 __tmp__._1;
        };
        var _x102:go.GoUInt64 = (0 : go.GoUInt64);
        var _x103:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x67, _x89, ((_x101 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x102 = @:tmpset0 __tmp__._0;
            _x103 = @:tmpset0 __tmp__._1;
        };
        var _x104:go.GoUInt64 = (0 : go.GoUInt64);
        var _x105:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((_x68 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64), _x91, ((_x103 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x104 = @:tmpset0 __tmp__._0;
            _x105 = @:tmpset0 __tmp__._1;
        };
        var _x106:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x92, (4294967297i64 : go.GoUInt64));
            _x106 = @:tmpset0 __tmp__._1;
        };
        var _x108:go.GoUInt64 = (0 : go.GoUInt64);
        var _x109:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x106, (-1i64 : go.GoUInt64));
            _x109 = @:tmpset0 __tmp__._0;
            _x108 = @:tmpset0 __tmp__._1;
        };
        var _x110:go.GoUInt64 = (0 : go.GoUInt64);
        var _x111:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x106, (-1i64 : go.GoUInt64));
            _x111 = @:tmpset0 __tmp__._0;
            _x110 = @:tmpset0 __tmp__._1;
        };
        var _x112:go.GoUInt64 = (0 : go.GoUInt64);
        var _x113:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x106, (-1i64 : go.GoUInt64));
            _x113 = @:tmpset0 __tmp__._0;
            _x112 = @:tmpset0 __tmp__._1;
        };
        var _x114:go.GoUInt64 = (0 : go.GoUInt64);
        var _x115:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x106, (-2i64 : go.GoUInt64));
            _x115 = @:tmpset0 __tmp__._0;
            _x114 = @:tmpset0 __tmp__._1;
        };
        var _x116:go.GoUInt64 = (0 : go.GoUInt64);
        var _x117:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x106, (-4294967296i64 : go.GoUInt64));
            _x117 = @:tmpset0 __tmp__._0;
            _x116 = @:tmpset0 __tmp__._1;
        };
        var _x118:go.GoUInt64 = (0 : go.GoUInt64);
        var _x119:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x106, (4294967295i64 : go.GoUInt64));
            _x119 = @:tmpset0 __tmp__._0;
            _x118 = @:tmpset0 __tmp__._1;
        };
        var _x120:go.GoUInt64 = (0 : go.GoUInt64);
        var _x121:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x119, _x116, (0i64 : go.GoUInt64));
            _x120 = @:tmpset0 __tmp__._0;
            _x121 = @:tmpset0 __tmp__._1;
        };
        var _x122:go.GoUInt64 = (0 : go.GoUInt64);
        var _x123:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x117, _x114, ((_x121 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x122 = @:tmpset0 __tmp__._0;
            _x123 = @:tmpset0 __tmp__._1;
        };
        var _x124:go.GoUInt64 = (0 : go.GoUInt64);
        var _x125:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x115, _x112, ((_x123 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x124 = @:tmpset0 __tmp__._0;
            _x125 = @:tmpset0 __tmp__._1;
        };
        var _x126:go.GoUInt64 = (0 : go.GoUInt64);
        var _x127:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x113, _x110, ((_x125 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x126 = @:tmpset0 __tmp__._0;
            _x127 = @:tmpset0 __tmp__._1;
        };
        var _x128:go.GoUInt64 = (0 : go.GoUInt64);
        var _x129:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x111, _x108, ((_x127 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x128 = @:tmpset0 __tmp__._0;
            _x129 = @:tmpset0 __tmp__._1;
        };
        var _x130 = ((((_x129 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x109 : go.GoUInt64) : go.GoUInt64);
        var _x132:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x92, _x118, (0i64 : go.GoUInt64));
            _x132 = @:tmpset0 __tmp__._1;
        };
        var _x133:go.GoUInt64 = (0 : go.GoUInt64);
        var _x134:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x94, _x120, ((_x132 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x133 = @:tmpset0 __tmp__._0;
            _x134 = @:tmpset0 __tmp__._1;
        };
        var _x135:go.GoUInt64 = (0 : go.GoUInt64);
        var _x136:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x96, _x122, ((_x134 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x135 = @:tmpset0 __tmp__._0;
            _x136 = @:tmpset0 __tmp__._1;
        };
        var _x137:go.GoUInt64 = (0 : go.GoUInt64);
        var _x138:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x98, _x124, ((_x136 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x137 = @:tmpset0 __tmp__._0;
            _x138 = @:tmpset0 __tmp__._1;
        };
        var _x139:go.GoUInt64 = (0 : go.GoUInt64);
        var _x140:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x100, _x126, ((_x138 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x139 = @:tmpset0 __tmp__._0;
            _x140 = @:tmpset0 __tmp__._1;
        };
        var _x141:go.GoUInt64 = (0 : go.GoUInt64);
        var _x142:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x102, _x128, ((_x140 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x141 = @:tmpset0 __tmp__._0;
            _x142 = @:tmpset0 __tmp__._1;
        };
        var _x143:go.GoUInt64 = (0 : go.GoUInt64);
        var _x144:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x104, _x130, ((_x142 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x143 = @:tmpset0 __tmp__._0;
            _x144 = @:tmpset0 __tmp__._1;
        };
        var _x145 = ((((_x144 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + ((_x105 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x146:go.GoUInt64 = (0 : go.GoUInt64);
        var _x147:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(5 : go.GoInt)]);
            _x147 = @:tmpset0 __tmp__._0;
            _x146 = @:tmpset0 __tmp__._1;
        };
        var _x148:go.GoUInt64 = (0 : go.GoUInt64);
        var _x149:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(4 : go.GoInt)]);
            _x149 = @:tmpset0 __tmp__._0;
            _x148 = @:tmpset0 __tmp__._1;
        };
        var _x150:go.GoUInt64 = (0 : go.GoUInt64);
        var _x151:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(3 : go.GoInt)]);
            _x151 = @:tmpset0 __tmp__._0;
            _x150 = @:tmpset0 __tmp__._1;
        };
        var _x152:go.GoUInt64 = (0 : go.GoUInt64);
        var _x153:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(2 : go.GoInt)]);
            _x153 = @:tmpset0 __tmp__._0;
            _x152 = @:tmpset0 __tmp__._1;
        };
        var _x154:go.GoUInt64 = (0 : go.GoUInt64);
        var _x155:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(1 : go.GoInt)]);
            _x155 = @:tmpset0 __tmp__._0;
            _x154 = @:tmpset0 __tmp__._1;
        };
        var _x156:go.GoUInt64 = (0 : go.GoUInt64);
        var _x157:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(0 : go.GoInt)]);
            _x157 = @:tmpset0 __tmp__._0;
            _x156 = @:tmpset0 __tmp__._1;
        };
        var _x158:go.GoUInt64 = (0 : go.GoUInt64);
        var _x159:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x157, _x154, (0i64 : go.GoUInt64));
            _x158 = @:tmpset0 __tmp__._0;
            _x159 = @:tmpset0 __tmp__._1;
        };
        var _x160:go.GoUInt64 = (0 : go.GoUInt64);
        var _x161:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x155, _x152, ((_x159 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x160 = @:tmpset0 __tmp__._0;
            _x161 = @:tmpset0 __tmp__._1;
        };
        var _x162:go.GoUInt64 = (0 : go.GoUInt64);
        var _x163:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x153, _x150, ((_x161 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x162 = @:tmpset0 __tmp__._0;
            _x163 = @:tmpset0 __tmp__._1;
        };
        var _x164:go.GoUInt64 = (0 : go.GoUInt64);
        var _x165:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x151, _x148, ((_x163 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x164 = @:tmpset0 __tmp__._0;
            _x165 = @:tmpset0 __tmp__._1;
        };
        var _x166:go.GoUInt64 = (0 : go.GoUInt64);
        var _x167:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x149, _x146, ((_x165 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x166 = @:tmpset0 __tmp__._0;
            _x167 = @:tmpset0 __tmp__._1;
        };
        var _x168 = ((((_x167 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x147 : go.GoUInt64) : go.GoUInt64);
        var _x169:go.GoUInt64 = (0 : go.GoUInt64);
        var _x170:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x133, _x156, (0i64 : go.GoUInt64));
            _x169 = @:tmpset0 __tmp__._0;
            _x170 = @:tmpset0 __tmp__._1;
        };
        var _x171:go.GoUInt64 = (0 : go.GoUInt64);
        var _x172:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x135, _x158, ((_x170 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x171 = @:tmpset0 __tmp__._0;
            _x172 = @:tmpset0 __tmp__._1;
        };
        var _x173:go.GoUInt64 = (0 : go.GoUInt64);
        var _x174:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x137, _x160, ((_x172 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x173 = @:tmpset0 __tmp__._0;
            _x174 = @:tmpset0 __tmp__._1;
        };
        var _x175:go.GoUInt64 = (0 : go.GoUInt64);
        var _x176:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x139, _x162, ((_x174 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x175 = @:tmpset0 __tmp__._0;
            _x176 = @:tmpset0 __tmp__._1;
        };
        var _x177:go.GoUInt64 = (0 : go.GoUInt64);
        var _x178:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x141, _x164, ((_x176 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x177 = @:tmpset0 __tmp__._0;
            _x178 = @:tmpset0 __tmp__._1;
        };
        var _x179:go.GoUInt64 = (0 : go.GoUInt64);
        var _x180:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x143, _x166, ((_x178 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x179 = @:tmpset0 __tmp__._0;
            _x180 = @:tmpset0 __tmp__._1;
        };
        var _x181:go.GoUInt64 = (0 : go.GoUInt64);
        var _x182:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x145, _x168, ((_x180 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x181 = @:tmpset0 __tmp__._0;
            _x182 = @:tmpset0 __tmp__._1;
        };
        var _x183:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x169, (4294967297i64 : go.GoUInt64));
            _x183 = @:tmpset0 __tmp__._1;
        };
        var _x185:go.GoUInt64 = (0 : go.GoUInt64);
        var _x186:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x183, (-1i64 : go.GoUInt64));
            _x186 = @:tmpset0 __tmp__._0;
            _x185 = @:tmpset0 __tmp__._1;
        };
        var _x187:go.GoUInt64 = (0 : go.GoUInt64);
        var _x188:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x183, (-1i64 : go.GoUInt64));
            _x188 = @:tmpset0 __tmp__._0;
            _x187 = @:tmpset0 __tmp__._1;
        };
        var _x189:go.GoUInt64 = (0 : go.GoUInt64);
        var _x190:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x183, (-1i64 : go.GoUInt64));
            _x190 = @:tmpset0 __tmp__._0;
            _x189 = @:tmpset0 __tmp__._1;
        };
        var _x191:go.GoUInt64 = (0 : go.GoUInt64);
        var _x192:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x183, (-2i64 : go.GoUInt64));
            _x192 = @:tmpset0 __tmp__._0;
            _x191 = @:tmpset0 __tmp__._1;
        };
        var _x193:go.GoUInt64 = (0 : go.GoUInt64);
        var _x194:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x183, (-4294967296i64 : go.GoUInt64));
            _x194 = @:tmpset0 __tmp__._0;
            _x193 = @:tmpset0 __tmp__._1;
        };
        var _x195:go.GoUInt64 = (0 : go.GoUInt64);
        var _x196:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x183, (4294967295i64 : go.GoUInt64));
            _x196 = @:tmpset0 __tmp__._0;
            _x195 = @:tmpset0 __tmp__._1;
        };
        var _x197:go.GoUInt64 = (0 : go.GoUInt64);
        var _x198:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x196, _x193, (0i64 : go.GoUInt64));
            _x197 = @:tmpset0 __tmp__._0;
            _x198 = @:tmpset0 __tmp__._1;
        };
        var _x199:go.GoUInt64 = (0 : go.GoUInt64);
        var _x200:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x194, _x191, ((_x198 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x199 = @:tmpset0 __tmp__._0;
            _x200 = @:tmpset0 __tmp__._1;
        };
        var _x201:go.GoUInt64 = (0 : go.GoUInt64);
        var _x202:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x192, _x189, ((_x200 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x201 = @:tmpset0 __tmp__._0;
            _x202 = @:tmpset0 __tmp__._1;
        };
        var _x203:go.GoUInt64 = (0 : go.GoUInt64);
        var _x204:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x190, _x187, ((_x202 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x203 = @:tmpset0 __tmp__._0;
            _x204 = @:tmpset0 __tmp__._1;
        };
        var _x205:go.GoUInt64 = (0 : go.GoUInt64);
        var _x206:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x188, _x185, ((_x204 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x205 = @:tmpset0 __tmp__._0;
            _x206 = @:tmpset0 __tmp__._1;
        };
        var _x207 = ((((_x206 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x186 : go.GoUInt64) : go.GoUInt64);
        var _x209:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x169, _x195, (0i64 : go.GoUInt64));
            _x209 = @:tmpset0 __tmp__._1;
        };
        var _x210:go.GoUInt64 = (0 : go.GoUInt64);
        var _x211:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x171, _x197, ((_x209 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x210 = @:tmpset0 __tmp__._0;
            _x211 = @:tmpset0 __tmp__._1;
        };
        var _x212:go.GoUInt64 = (0 : go.GoUInt64);
        var _x213:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x173, _x199, ((_x211 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x212 = @:tmpset0 __tmp__._0;
            _x213 = @:tmpset0 __tmp__._1;
        };
        var _x214:go.GoUInt64 = (0 : go.GoUInt64);
        var _x215:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x175, _x201, ((_x213 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x214 = @:tmpset0 __tmp__._0;
            _x215 = @:tmpset0 __tmp__._1;
        };
        var _x216:go.GoUInt64 = (0 : go.GoUInt64);
        var _x217:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x177, _x203, ((_x215 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x216 = @:tmpset0 __tmp__._0;
            _x217 = @:tmpset0 __tmp__._1;
        };
        var _x218:go.GoUInt64 = (0 : go.GoUInt64);
        var _x219:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x179, _x205, ((_x217 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x218 = @:tmpset0 __tmp__._0;
            _x219 = @:tmpset0 __tmp__._1;
        };
        var _x220:go.GoUInt64 = (0 : go.GoUInt64);
        var _x221:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x181, _x207, ((_x219 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x220 = @:tmpset0 __tmp__._0;
            _x221 = @:tmpset0 __tmp__._1;
        };
        var _x222 = ((((_x221 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + ((_x182 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x223:go.GoUInt64 = (0 : go.GoUInt64);
        var _x224:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(5 : go.GoInt)]);
            _x224 = @:tmpset0 __tmp__._0;
            _x223 = @:tmpset0 __tmp__._1;
        };
        var _x225:go.GoUInt64 = (0 : go.GoUInt64);
        var _x226:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(4 : go.GoInt)]);
            _x226 = @:tmpset0 __tmp__._0;
            _x225 = @:tmpset0 __tmp__._1;
        };
        var _x227:go.GoUInt64 = (0 : go.GoUInt64);
        var _x228:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(3 : go.GoInt)]);
            _x228 = @:tmpset0 __tmp__._0;
            _x227 = @:tmpset0 __tmp__._1;
        };
        var _x229:go.GoUInt64 = (0 : go.GoUInt64);
        var _x230:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(2 : go.GoInt)]);
            _x230 = @:tmpset0 __tmp__._0;
            _x229 = @:tmpset0 __tmp__._1;
        };
        var _x231:go.GoUInt64 = (0 : go.GoUInt64);
        var _x232:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(1 : go.GoInt)]);
            _x232 = @:tmpset0 __tmp__._0;
            _x231 = @:tmpset0 __tmp__._1;
        };
        var _x233:go.GoUInt64 = (0 : go.GoUInt64);
        var _x234:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(0 : go.GoInt)]);
            _x234 = @:tmpset0 __tmp__._0;
            _x233 = @:tmpset0 __tmp__._1;
        };
        var _x235:go.GoUInt64 = (0 : go.GoUInt64);
        var _x236:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x234, _x231, (0i64 : go.GoUInt64));
            _x235 = @:tmpset0 __tmp__._0;
            _x236 = @:tmpset0 __tmp__._1;
        };
        var _x237:go.GoUInt64 = (0 : go.GoUInt64);
        var _x238:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x232, _x229, ((_x236 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x237 = @:tmpset0 __tmp__._0;
            _x238 = @:tmpset0 __tmp__._1;
        };
        var _x239:go.GoUInt64 = (0 : go.GoUInt64);
        var _x240:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x230, _x227, ((_x238 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x239 = @:tmpset0 __tmp__._0;
            _x240 = @:tmpset0 __tmp__._1;
        };
        var _x241:go.GoUInt64 = (0 : go.GoUInt64);
        var _x242:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x228, _x225, ((_x240 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x241 = @:tmpset0 __tmp__._0;
            _x242 = @:tmpset0 __tmp__._1;
        };
        var _x243:go.GoUInt64 = (0 : go.GoUInt64);
        var _x244:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x226, _x223, ((_x242 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x243 = @:tmpset0 __tmp__._0;
            _x244 = @:tmpset0 __tmp__._1;
        };
        var _x245 = ((((_x244 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x224 : go.GoUInt64) : go.GoUInt64);
        var _x246:go.GoUInt64 = (0 : go.GoUInt64);
        var _x247:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x210, _x233, (0i64 : go.GoUInt64));
            _x246 = @:tmpset0 __tmp__._0;
            _x247 = @:tmpset0 __tmp__._1;
        };
        var _x248:go.GoUInt64 = (0 : go.GoUInt64);
        var _x249:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x212, _x235, ((_x247 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x248 = @:tmpset0 __tmp__._0;
            _x249 = @:tmpset0 __tmp__._1;
        };
        var _x250:go.GoUInt64 = (0 : go.GoUInt64);
        var _x251:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x214, _x237, ((_x249 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x250 = @:tmpset0 __tmp__._0;
            _x251 = @:tmpset0 __tmp__._1;
        };
        var _x252:go.GoUInt64 = (0 : go.GoUInt64);
        var _x253:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x216, _x239, ((_x251 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x252 = @:tmpset0 __tmp__._0;
            _x253 = @:tmpset0 __tmp__._1;
        };
        var _x254:go.GoUInt64 = (0 : go.GoUInt64);
        var _x255:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x218, _x241, ((_x253 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x254 = @:tmpset0 __tmp__._0;
            _x255 = @:tmpset0 __tmp__._1;
        };
        var _x256:go.GoUInt64 = (0 : go.GoUInt64);
        var _x257:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x220, _x243, ((_x255 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x256 = @:tmpset0 __tmp__._0;
            _x257 = @:tmpset0 __tmp__._1;
        };
        var _x258:go.GoUInt64 = (0 : go.GoUInt64);
        var _x259:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x222, _x245, ((_x257 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x258 = @:tmpset0 __tmp__._0;
            _x259 = @:tmpset0 __tmp__._1;
        };
        var _x260:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x246, (4294967297i64 : go.GoUInt64));
            _x260 = @:tmpset0 __tmp__._1;
        };
        var _x262:go.GoUInt64 = (0 : go.GoUInt64);
        var _x263:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x260, (-1i64 : go.GoUInt64));
            _x263 = @:tmpset0 __tmp__._0;
            _x262 = @:tmpset0 __tmp__._1;
        };
        var _x264:go.GoUInt64 = (0 : go.GoUInt64);
        var _x265:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x260, (-1i64 : go.GoUInt64));
            _x265 = @:tmpset0 __tmp__._0;
            _x264 = @:tmpset0 __tmp__._1;
        };
        var _x266:go.GoUInt64 = (0 : go.GoUInt64);
        var _x267:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x260, (-1i64 : go.GoUInt64));
            _x267 = @:tmpset0 __tmp__._0;
            _x266 = @:tmpset0 __tmp__._1;
        };
        var _x268:go.GoUInt64 = (0 : go.GoUInt64);
        var _x269:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x260, (-2i64 : go.GoUInt64));
            _x269 = @:tmpset0 __tmp__._0;
            _x268 = @:tmpset0 __tmp__._1;
        };
        var _x270:go.GoUInt64 = (0 : go.GoUInt64);
        var _x271:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x260, (-4294967296i64 : go.GoUInt64));
            _x271 = @:tmpset0 __tmp__._0;
            _x270 = @:tmpset0 __tmp__._1;
        };
        var _x272:go.GoUInt64 = (0 : go.GoUInt64);
        var _x273:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x260, (4294967295i64 : go.GoUInt64));
            _x273 = @:tmpset0 __tmp__._0;
            _x272 = @:tmpset0 __tmp__._1;
        };
        var _x274:go.GoUInt64 = (0 : go.GoUInt64);
        var _x275:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x273, _x270, (0i64 : go.GoUInt64));
            _x274 = @:tmpset0 __tmp__._0;
            _x275 = @:tmpset0 __tmp__._1;
        };
        var _x276:go.GoUInt64 = (0 : go.GoUInt64);
        var _x277:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x271, _x268, ((_x275 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x276 = @:tmpset0 __tmp__._0;
            _x277 = @:tmpset0 __tmp__._1;
        };
        var _x278:go.GoUInt64 = (0 : go.GoUInt64);
        var _x279:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x269, _x266, ((_x277 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x278 = @:tmpset0 __tmp__._0;
            _x279 = @:tmpset0 __tmp__._1;
        };
        var _x280:go.GoUInt64 = (0 : go.GoUInt64);
        var _x281:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x267, _x264, ((_x279 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x280 = @:tmpset0 __tmp__._0;
            _x281 = @:tmpset0 __tmp__._1;
        };
        var _x282:go.GoUInt64 = (0 : go.GoUInt64);
        var _x283:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x265, _x262, ((_x281 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x282 = @:tmpset0 __tmp__._0;
            _x283 = @:tmpset0 __tmp__._1;
        };
        var _x284 = ((((_x283 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x263 : go.GoUInt64) : go.GoUInt64);
        var _x286:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x246, _x272, (0i64 : go.GoUInt64));
            _x286 = @:tmpset0 __tmp__._1;
        };
        var _x287:go.GoUInt64 = (0 : go.GoUInt64);
        var _x288:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x248, _x274, ((_x286 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x287 = @:tmpset0 __tmp__._0;
            _x288 = @:tmpset0 __tmp__._1;
        };
        var _x289:go.GoUInt64 = (0 : go.GoUInt64);
        var _x290:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x250, _x276, ((_x288 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x289 = @:tmpset0 __tmp__._0;
            _x290 = @:tmpset0 __tmp__._1;
        };
        var _x291:go.GoUInt64 = (0 : go.GoUInt64);
        var _x292:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x252, _x278, ((_x290 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x291 = @:tmpset0 __tmp__._0;
            _x292 = @:tmpset0 __tmp__._1;
        };
        var _x293:go.GoUInt64 = (0 : go.GoUInt64);
        var _x294:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x254, _x280, ((_x292 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x293 = @:tmpset0 __tmp__._0;
            _x294 = @:tmpset0 __tmp__._1;
        };
        var _x295:go.GoUInt64 = (0 : go.GoUInt64);
        var _x296:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x256, _x282, ((_x294 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x295 = @:tmpset0 __tmp__._0;
            _x296 = @:tmpset0 __tmp__._1;
        };
        var _x297:go.GoUInt64 = (0 : go.GoUInt64);
        var _x298:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x258, _x284, ((_x296 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x297 = @:tmpset0 __tmp__._0;
            _x298 = @:tmpset0 __tmp__._1;
        };
        var _x299 = ((((_x298 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + ((_x259 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x300:go.GoUInt64 = (0 : go.GoUInt64);
        var _x301:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(5 : go.GoInt)]);
            _x301 = @:tmpset0 __tmp__._0;
            _x300 = @:tmpset0 __tmp__._1;
        };
        var _x302:go.GoUInt64 = (0 : go.GoUInt64);
        var _x303:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(4 : go.GoInt)]);
            _x303 = @:tmpset0 __tmp__._0;
            _x302 = @:tmpset0 __tmp__._1;
        };
        var _x304:go.GoUInt64 = (0 : go.GoUInt64);
        var _x305:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(3 : go.GoInt)]);
            _x305 = @:tmpset0 __tmp__._0;
            _x304 = @:tmpset0 __tmp__._1;
        };
        var _x306:go.GoUInt64 = (0 : go.GoUInt64);
        var _x307:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(2 : go.GoInt)]);
            _x307 = @:tmpset0 __tmp__._0;
            _x306 = @:tmpset0 __tmp__._1;
        };
        var _x308:go.GoUInt64 = (0 : go.GoUInt64);
        var _x309:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(1 : go.GoInt)]);
            _x309 = @:tmpset0 __tmp__._0;
            _x308 = @:tmpset0 __tmp__._1;
        };
        var _x310:go.GoUInt64 = (0 : go.GoUInt64);
        var _x311:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(0 : go.GoInt)]);
            _x311 = @:tmpset0 __tmp__._0;
            _x310 = @:tmpset0 __tmp__._1;
        };
        var _x312:go.GoUInt64 = (0 : go.GoUInt64);
        var _x313:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x311, _x308, (0i64 : go.GoUInt64));
            _x312 = @:tmpset0 __tmp__._0;
            _x313 = @:tmpset0 __tmp__._1;
        };
        var _x314:go.GoUInt64 = (0 : go.GoUInt64);
        var _x315:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x309, _x306, ((_x313 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x314 = @:tmpset0 __tmp__._0;
            _x315 = @:tmpset0 __tmp__._1;
        };
        var _x316:go.GoUInt64 = (0 : go.GoUInt64);
        var _x317:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x307, _x304, ((_x315 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x316 = @:tmpset0 __tmp__._0;
            _x317 = @:tmpset0 __tmp__._1;
        };
        var _x318:go.GoUInt64 = (0 : go.GoUInt64);
        var _x319:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x305, _x302, ((_x317 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x318 = @:tmpset0 __tmp__._0;
            _x319 = @:tmpset0 __tmp__._1;
        };
        var _x320:go.GoUInt64 = (0 : go.GoUInt64);
        var _x321:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x303, _x300, ((_x319 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x320 = @:tmpset0 __tmp__._0;
            _x321 = @:tmpset0 __tmp__._1;
        };
        var _x322 = ((((_x321 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x301 : go.GoUInt64) : go.GoUInt64);
        var _x323:go.GoUInt64 = (0 : go.GoUInt64);
        var _x324:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x287, _x310, (0i64 : go.GoUInt64));
            _x323 = @:tmpset0 __tmp__._0;
            _x324 = @:tmpset0 __tmp__._1;
        };
        var _x325:go.GoUInt64 = (0 : go.GoUInt64);
        var _x326:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x289, _x312, ((_x324 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x325 = @:tmpset0 __tmp__._0;
            _x326 = @:tmpset0 __tmp__._1;
        };
        var _x327:go.GoUInt64 = (0 : go.GoUInt64);
        var _x328:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x291, _x314, ((_x326 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x327 = @:tmpset0 __tmp__._0;
            _x328 = @:tmpset0 __tmp__._1;
        };
        var _x329:go.GoUInt64 = (0 : go.GoUInt64);
        var _x330:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x293, _x316, ((_x328 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x329 = @:tmpset0 __tmp__._0;
            _x330 = @:tmpset0 __tmp__._1;
        };
        var _x331:go.GoUInt64 = (0 : go.GoUInt64);
        var _x332:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x295, _x318, ((_x330 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x331 = @:tmpset0 __tmp__._0;
            _x332 = @:tmpset0 __tmp__._1;
        };
        var _x333:go.GoUInt64 = (0 : go.GoUInt64);
        var _x334:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x297, _x320, ((_x332 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x333 = @:tmpset0 __tmp__._0;
            _x334 = @:tmpset0 __tmp__._1;
        };
        var _x335:go.GoUInt64 = (0 : go.GoUInt64);
        var _x336:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x299, _x322, ((_x334 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x335 = @:tmpset0 __tmp__._0;
            _x336 = @:tmpset0 __tmp__._1;
        };
        var _x337:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x323, (4294967297i64 : go.GoUInt64));
            _x337 = @:tmpset0 __tmp__._1;
        };
        var _x339:go.GoUInt64 = (0 : go.GoUInt64);
        var _x340:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x337, (-1i64 : go.GoUInt64));
            _x340 = @:tmpset0 __tmp__._0;
            _x339 = @:tmpset0 __tmp__._1;
        };
        var _x341:go.GoUInt64 = (0 : go.GoUInt64);
        var _x342:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x337, (-1i64 : go.GoUInt64));
            _x342 = @:tmpset0 __tmp__._0;
            _x341 = @:tmpset0 __tmp__._1;
        };
        var _x343:go.GoUInt64 = (0 : go.GoUInt64);
        var _x344:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x337, (-1i64 : go.GoUInt64));
            _x344 = @:tmpset0 __tmp__._0;
            _x343 = @:tmpset0 __tmp__._1;
        };
        var _x345:go.GoUInt64 = (0 : go.GoUInt64);
        var _x346:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x337, (-2i64 : go.GoUInt64));
            _x346 = @:tmpset0 __tmp__._0;
            _x345 = @:tmpset0 __tmp__._1;
        };
        var _x347:go.GoUInt64 = (0 : go.GoUInt64);
        var _x348:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x337, (-4294967296i64 : go.GoUInt64));
            _x348 = @:tmpset0 __tmp__._0;
            _x347 = @:tmpset0 __tmp__._1;
        };
        var _x349:go.GoUInt64 = (0 : go.GoUInt64);
        var _x350:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x337, (4294967295i64 : go.GoUInt64));
            _x350 = @:tmpset0 __tmp__._0;
            _x349 = @:tmpset0 __tmp__._1;
        };
        var _x351:go.GoUInt64 = (0 : go.GoUInt64);
        var _x352:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x350, _x347, (0i64 : go.GoUInt64));
            _x351 = @:tmpset0 __tmp__._0;
            _x352 = @:tmpset0 __tmp__._1;
        };
        var _x353:go.GoUInt64 = (0 : go.GoUInt64);
        var _x354:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x348, _x345, ((_x352 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x353 = @:tmpset0 __tmp__._0;
            _x354 = @:tmpset0 __tmp__._1;
        };
        var _x355:go.GoUInt64 = (0 : go.GoUInt64);
        var _x356:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x346, _x343, ((_x354 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x355 = @:tmpset0 __tmp__._0;
            _x356 = @:tmpset0 __tmp__._1;
        };
        var _x357:go.GoUInt64 = (0 : go.GoUInt64);
        var _x358:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x344, _x341, ((_x356 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x357 = @:tmpset0 __tmp__._0;
            _x358 = @:tmpset0 __tmp__._1;
        };
        var _x359:go.GoUInt64 = (0 : go.GoUInt64);
        var _x360:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x342, _x339, ((_x358 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x359 = @:tmpset0 __tmp__._0;
            _x360 = @:tmpset0 __tmp__._1;
        };
        var _x361 = ((((_x360 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x340 : go.GoUInt64) : go.GoUInt64);
        var _x363:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x323, _x349, (0i64 : go.GoUInt64));
            _x363 = @:tmpset0 __tmp__._1;
        };
        var _x364:go.GoUInt64 = (0 : go.GoUInt64);
        var _x365:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x325, _x351, ((_x363 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x364 = @:tmpset0 __tmp__._0;
            _x365 = @:tmpset0 __tmp__._1;
        };
        var _x366:go.GoUInt64 = (0 : go.GoUInt64);
        var _x367:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x327, _x353, ((_x365 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x366 = @:tmpset0 __tmp__._0;
            _x367 = @:tmpset0 __tmp__._1;
        };
        var _x368:go.GoUInt64 = (0 : go.GoUInt64);
        var _x369:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x329, _x355, ((_x367 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x368 = @:tmpset0 __tmp__._0;
            _x369 = @:tmpset0 __tmp__._1;
        };
        var _x370:go.GoUInt64 = (0 : go.GoUInt64);
        var _x371:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x331, _x357, ((_x369 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x370 = @:tmpset0 __tmp__._0;
            _x371 = @:tmpset0 __tmp__._1;
        };
        var _x372:go.GoUInt64 = (0 : go.GoUInt64);
        var _x373:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x333, _x359, ((_x371 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x372 = @:tmpset0 __tmp__._0;
            _x373 = @:tmpset0 __tmp__._1;
        };
        var _x374:go.GoUInt64 = (0 : go.GoUInt64);
        var _x375:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x335, _x361, ((_x373 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x374 = @:tmpset0 __tmp__._0;
            _x375 = @:tmpset0 __tmp__._1;
        };
        var _x376 = ((((_x375 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + ((_x336 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x377:go.GoUInt64 = (0 : go.GoUInt64);
        var _x378:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(5 : go.GoInt)]);
            _x378 = @:tmpset0 __tmp__._0;
            _x377 = @:tmpset0 __tmp__._1;
        };
        var _x379:go.GoUInt64 = (0 : go.GoUInt64);
        var _x380:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(4 : go.GoInt)]);
            _x380 = @:tmpset0 __tmp__._0;
            _x379 = @:tmpset0 __tmp__._1;
        };
        var _x381:go.GoUInt64 = (0 : go.GoUInt64);
        var _x382:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(3 : go.GoInt)]);
            _x382 = @:tmpset0 __tmp__._0;
            _x381 = @:tmpset0 __tmp__._1;
        };
        var _x383:go.GoUInt64 = (0 : go.GoUInt64);
        var _x384:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(2 : go.GoInt)]);
            _x384 = @:tmpset0 __tmp__._0;
            _x383 = @:tmpset0 __tmp__._1;
        };
        var _x385:go.GoUInt64 = (0 : go.GoUInt64);
        var _x386:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(1 : go.GoInt)]);
            _x386 = @:tmpset0 __tmp__._0;
            _x385 = @:tmpset0 __tmp__._1;
        };
        var _x387:go.GoUInt64 = (0 : go.GoUInt64);
        var _x388:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(0 : go.GoInt)]);
            _x388 = @:tmpset0 __tmp__._0;
            _x387 = @:tmpset0 __tmp__._1;
        };
        var _x389:go.GoUInt64 = (0 : go.GoUInt64);
        var _x390:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x388, _x385, (0i64 : go.GoUInt64));
            _x389 = @:tmpset0 __tmp__._0;
            _x390 = @:tmpset0 __tmp__._1;
        };
        var _x391:go.GoUInt64 = (0 : go.GoUInt64);
        var _x392:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x386, _x383, ((_x390 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x391 = @:tmpset0 __tmp__._0;
            _x392 = @:tmpset0 __tmp__._1;
        };
        var _x393:go.GoUInt64 = (0 : go.GoUInt64);
        var _x394:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x384, _x381, ((_x392 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x393 = @:tmpset0 __tmp__._0;
            _x394 = @:tmpset0 __tmp__._1;
        };
        var _x395:go.GoUInt64 = (0 : go.GoUInt64);
        var _x396:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x382, _x379, ((_x394 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x395 = @:tmpset0 __tmp__._0;
            _x396 = @:tmpset0 __tmp__._1;
        };
        var _x397:go.GoUInt64 = (0 : go.GoUInt64);
        var _x398:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x380, _x377, ((_x396 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x397 = @:tmpset0 __tmp__._0;
            _x398 = @:tmpset0 __tmp__._1;
        };
        var _x399 = ((((_x398 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x378 : go.GoUInt64) : go.GoUInt64);
        var _x400:go.GoUInt64 = (0 : go.GoUInt64);
        var _x401:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x364, _x387, (0i64 : go.GoUInt64));
            _x400 = @:tmpset0 __tmp__._0;
            _x401 = @:tmpset0 __tmp__._1;
        };
        var _x402:go.GoUInt64 = (0 : go.GoUInt64);
        var _x403:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x366, _x389, ((_x401 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x402 = @:tmpset0 __tmp__._0;
            _x403 = @:tmpset0 __tmp__._1;
        };
        var _x404:go.GoUInt64 = (0 : go.GoUInt64);
        var _x405:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x368, _x391, ((_x403 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x404 = @:tmpset0 __tmp__._0;
            _x405 = @:tmpset0 __tmp__._1;
        };
        var _x406:go.GoUInt64 = (0 : go.GoUInt64);
        var _x407:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x370, _x393, ((_x405 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x406 = @:tmpset0 __tmp__._0;
            _x407 = @:tmpset0 __tmp__._1;
        };
        var _x408:go.GoUInt64 = (0 : go.GoUInt64);
        var _x409:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x372, _x395, ((_x407 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x408 = @:tmpset0 __tmp__._0;
            _x409 = @:tmpset0 __tmp__._1;
        };
        var _x410:go.GoUInt64 = (0 : go.GoUInt64);
        var _x411:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x374, _x397, ((_x409 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x410 = @:tmpset0 __tmp__._0;
            _x411 = @:tmpset0 __tmp__._1;
        };
        var _x412:go.GoUInt64 = (0 : go.GoUInt64);
        var _x413:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x376, _x399, ((_x411 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x412 = @:tmpset0 __tmp__._0;
            _x413 = @:tmpset0 __tmp__._1;
        };
        var _x414:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x400, (4294967297i64 : go.GoUInt64));
            _x414 = @:tmpset0 __tmp__._1;
        };
        var _x416:go.GoUInt64 = (0 : go.GoUInt64);
        var _x417:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x414, (-1i64 : go.GoUInt64));
            _x417 = @:tmpset0 __tmp__._0;
            _x416 = @:tmpset0 __tmp__._1;
        };
        var _x418:go.GoUInt64 = (0 : go.GoUInt64);
        var _x419:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x414, (-1i64 : go.GoUInt64));
            _x419 = @:tmpset0 __tmp__._0;
            _x418 = @:tmpset0 __tmp__._1;
        };
        var _x420:go.GoUInt64 = (0 : go.GoUInt64);
        var _x421:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x414, (-1i64 : go.GoUInt64));
            _x421 = @:tmpset0 __tmp__._0;
            _x420 = @:tmpset0 __tmp__._1;
        };
        var _x422:go.GoUInt64 = (0 : go.GoUInt64);
        var _x423:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x414, (-2i64 : go.GoUInt64));
            _x423 = @:tmpset0 __tmp__._0;
            _x422 = @:tmpset0 __tmp__._1;
        };
        var _x424:go.GoUInt64 = (0 : go.GoUInt64);
        var _x425:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x414, (-4294967296i64 : go.GoUInt64));
            _x425 = @:tmpset0 __tmp__._0;
            _x424 = @:tmpset0 __tmp__._1;
        };
        var _x426:go.GoUInt64 = (0 : go.GoUInt64);
        var _x427:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x414, (4294967295i64 : go.GoUInt64));
            _x427 = @:tmpset0 __tmp__._0;
            _x426 = @:tmpset0 __tmp__._1;
        };
        var _x428:go.GoUInt64 = (0 : go.GoUInt64);
        var _x429:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x427, _x424, (0i64 : go.GoUInt64));
            _x428 = @:tmpset0 __tmp__._0;
            _x429 = @:tmpset0 __tmp__._1;
        };
        var _x430:go.GoUInt64 = (0 : go.GoUInt64);
        var _x431:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x425, _x422, ((_x429 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x430 = @:tmpset0 __tmp__._0;
            _x431 = @:tmpset0 __tmp__._1;
        };
        var _x432:go.GoUInt64 = (0 : go.GoUInt64);
        var _x433:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x423, _x420, ((_x431 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x432 = @:tmpset0 __tmp__._0;
            _x433 = @:tmpset0 __tmp__._1;
        };
        var _x434:go.GoUInt64 = (0 : go.GoUInt64);
        var _x435:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x421, _x418, ((_x433 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x434 = @:tmpset0 __tmp__._0;
            _x435 = @:tmpset0 __tmp__._1;
        };
        var _x436:go.GoUInt64 = (0 : go.GoUInt64);
        var _x437:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x419, _x416, ((_x435 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x436 = @:tmpset0 __tmp__._0;
            _x437 = @:tmpset0 __tmp__._1;
        };
        var _x438 = ((((_x437 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x417 : go.GoUInt64) : go.GoUInt64);
        var _x440:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x400, _x426, (0i64 : go.GoUInt64));
            _x440 = @:tmpset0 __tmp__._1;
        };
        var _x441:go.GoUInt64 = (0 : go.GoUInt64);
        var _x442:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x402, _x428, ((_x440 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x441 = @:tmpset0 __tmp__._0;
            _x442 = @:tmpset0 __tmp__._1;
        };
        var _x443:go.GoUInt64 = (0 : go.GoUInt64);
        var _x444:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x404, _x430, ((_x442 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x443 = @:tmpset0 __tmp__._0;
            _x444 = @:tmpset0 __tmp__._1;
        };
        var _x445:go.GoUInt64 = (0 : go.GoUInt64);
        var _x446:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x406, _x432, ((_x444 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x445 = @:tmpset0 __tmp__._0;
            _x446 = @:tmpset0 __tmp__._1;
        };
        var _x447:go.GoUInt64 = (0 : go.GoUInt64);
        var _x448:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x408, _x434, ((_x446 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x447 = @:tmpset0 __tmp__._0;
            _x448 = @:tmpset0 __tmp__._1;
        };
        var _x449:go.GoUInt64 = (0 : go.GoUInt64);
        var _x450:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x410, _x436, ((_x448 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x449 = @:tmpset0 __tmp__._0;
            _x450 = @:tmpset0 __tmp__._1;
        };
        var _x451:go.GoUInt64 = (0 : go.GoUInt64);
        var _x452:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x412, _x438, ((_x450 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x451 = @:tmpset0 __tmp__._0;
            _x452 = @:tmpset0 __tmp__._1;
        };
        var _x453 = ((((_x452 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + ((_x413 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x454:go.GoUInt64 = (0 : go.GoUInt64);
        var _x455:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x441, (4294967295i64 : go.GoUInt64), (0i64 : go.GoUInt64));
            _x454 = @:tmpset0 __tmp__._0;
            _x455 = @:tmpset0 __tmp__._1;
        };
        var _x456:go.GoUInt64 = (0 : go.GoUInt64);
        var _x457:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x443, (-4294967296i64 : go.GoUInt64), ((_x455 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x456 = @:tmpset0 __tmp__._0;
            _x457 = @:tmpset0 __tmp__._1;
        };
        var _x458:go.GoUInt64 = (0 : go.GoUInt64);
        var _x459:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x445, (-2i64 : go.GoUInt64), ((_x457 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x458 = @:tmpset0 __tmp__._0;
            _x459 = @:tmpset0 __tmp__._1;
        };
        var _x460:go.GoUInt64 = (0 : go.GoUInt64);
        var _x461:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x447, (-1i64 : go.GoUInt64), ((_x459 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x460 = @:tmpset0 __tmp__._0;
            _x461 = @:tmpset0 __tmp__._1;
        };
        var _x462:go.GoUInt64 = (0 : go.GoUInt64);
        var _x463:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x449, (-1i64 : go.GoUInt64), ((_x461 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x462 = @:tmpset0 __tmp__._0;
            _x463 = @:tmpset0 __tmp__._1;
        };
        var _x464:go.GoUInt64 = (0 : go.GoUInt64);
        var _x465:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x451, (-1i64 : go.GoUInt64), ((_x463 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x464 = @:tmpset0 __tmp__._0;
            _x465 = @:tmpset0 __tmp__._1;
        };
        var _x467:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x453, (0i64 : go.GoUInt64), ((_x465 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x467 = @:tmpset0 __tmp__._1;
        };
        var _x468:go.GoUInt64 = (0 : go.GoUInt64), _x468__pointer__ = go.Go.pointer(_x468);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L766"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x468__pointer__, (_x467 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x454, _x441);
        var _x469:go.GoUInt64 = (0 : go.GoUInt64), _x469__pointer__ = go.Go.pointer(_x469);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L768"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x469__pointer__, (_x467 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x456, _x443);
        var _x470:go.GoUInt64 = (0 : go.GoUInt64), _x470__pointer__ = go.Go.pointer(_x470);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L770"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x470__pointer__, (_x467 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x458, _x445);
        var _x471:go.GoUInt64 = (0 : go.GoUInt64), _x471__pointer__ = go.Go.pointer(_x471);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L772"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x471__pointer__, (_x467 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x460, _x447);
        var _x472:go.GoUInt64 = (0 : go.GoUInt64), _x472__pointer__ = go.Go.pointer(_x472);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L774"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x472__pointer__, (_x467 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x462, _x449);
        var _x473:go.GoUInt64 = (0 : go.GoUInt64), _x473__pointer__ = go.Go.pointer(_x473);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L776"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x473__pointer__, (_x467 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x464, _x451);
        _out1[(0 : go.GoInt)] = _x468;
        _out1[(1 : go.GoInt)] = _x469;
        _out1[(2 : go.GoInt)] = _x470;
        _out1[(3 : go.GoInt)] = _x471;
        _out1[(4 : go.GoInt)] = _x472;
        _out1[(5 : go.GoInt)] = _x473;
    }
