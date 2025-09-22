package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p384ToMontgomery(_out1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>, _arg1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384nonmontgomerydomainfieldelement.T_p384NonMontgomeryDomainFieldElement>):Void {
        var _x1 = (_arg1[(1 : go.GoInt)] : go.GoUInt64);
        var _x2 = (_arg1[(2 : go.GoInt)] : go.GoUInt64);
        var _x3 = (_arg1[(3 : go.GoInt)] : go.GoUInt64);
        var _x4 = (_arg1[(4 : go.GoInt)] : go.GoUInt64);
        var _x5 = (_arg1[(5 : go.GoInt)] : go.GoUInt64);
        var _x6 = (_arg1[(0 : go.GoInt)] : go.GoUInt64);
        var _x7:go.GoUInt64 = (0 : go.GoUInt64);
        var _x8:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, (8589934592i64 : go.GoUInt64));
            _x8 = @:tmpset0 __tmp__._0;
            _x7 = @:tmpset0 __tmp__._1;
        };
        var _x9:go.GoUInt64 = (0 : go.GoUInt64);
        var _x10:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, (-8589934592i64 : go.GoUInt64));
            _x10 = @:tmpset0 __tmp__._0;
            _x9 = @:tmpset0 __tmp__._1;
        };
        var _x11:go.GoUInt64 = (0 : go.GoUInt64);
        var _x12:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, (8589934592i64 : go.GoUInt64));
            _x12 = @:tmpset0 __tmp__._0;
            _x11 = @:tmpset0 __tmp__._1;
        };
        var _x13:go.GoUInt64 = (0 : go.GoUInt64);
        var _x14:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, (-8589934591i64 : go.GoUInt64));
            _x14 = @:tmpset0 __tmp__._0;
            _x13 = @:tmpset0 __tmp__._1;
        };
        var _x15:go.GoUInt64 = (0 : go.GoUInt64);
        var _x16:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x14, _x11, (0i64 : go.GoUInt64));
            _x15 = @:tmpset0 __tmp__._0;
            _x16 = @:tmpset0 __tmp__._1;
        };
        var _x17:go.GoUInt64 = (0 : go.GoUInt64);
        var _x18:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x12, _x9, ((_x16 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x17 = @:tmpset0 __tmp__._0;
            _x18 = @:tmpset0 __tmp__._1;
        };
        var _x19:go.GoUInt64 = (0 : go.GoUInt64);
        var _x20:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x10, _x7, ((_x18 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x19 = @:tmpset0 __tmp__._0;
            _x20 = @:tmpset0 __tmp__._1;
        };
        var _x21:go.GoUInt64 = (0 : go.GoUInt64);
        var _x22:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x8, _x6, ((_x20 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x21 = @:tmpset0 __tmp__._0;
            _x22 = @:tmpset0 __tmp__._1;
        };
        var _x23:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x13, (4294967297i64 : go.GoUInt64));
            _x23 = @:tmpset0 __tmp__._1;
        };
        var _x25:go.GoUInt64 = (0 : go.GoUInt64);
        var _x26:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x23, (-1i64 : go.GoUInt64));
            _x26 = @:tmpset0 __tmp__._0;
            _x25 = @:tmpset0 __tmp__._1;
        };
        var _x27:go.GoUInt64 = (0 : go.GoUInt64);
        var _x28:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x23, (-1i64 : go.GoUInt64));
            _x28 = @:tmpset0 __tmp__._0;
            _x27 = @:tmpset0 __tmp__._1;
        };
        var _x29:go.GoUInt64 = (0 : go.GoUInt64);
        var _x30:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x23, (-1i64 : go.GoUInt64));
            _x30 = @:tmpset0 __tmp__._0;
            _x29 = @:tmpset0 __tmp__._1;
        };
        var _x31:go.GoUInt64 = (0 : go.GoUInt64);
        var _x32:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x23, (-2i64 : go.GoUInt64));
            _x32 = @:tmpset0 __tmp__._0;
            _x31 = @:tmpset0 __tmp__._1;
        };
        var _x33:go.GoUInt64 = (0 : go.GoUInt64);
        var _x34:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x23, (-4294967296i64 : go.GoUInt64));
            _x34 = @:tmpset0 __tmp__._0;
            _x33 = @:tmpset0 __tmp__._1;
        };
        var _x35:go.GoUInt64 = (0 : go.GoUInt64);
        var _x36:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x23, (4294967295i64 : go.GoUInt64));
            _x36 = @:tmpset0 __tmp__._0;
            _x35 = @:tmpset0 __tmp__._1;
        };
        var _x37:go.GoUInt64 = (0 : go.GoUInt64);
        var _x38:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x36, _x33, (0i64 : go.GoUInt64));
            _x37 = @:tmpset0 __tmp__._0;
            _x38 = @:tmpset0 __tmp__._1;
        };
        var _x39:go.GoUInt64 = (0 : go.GoUInt64);
        var _x40:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x34, _x31, ((_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x39 = @:tmpset0 __tmp__._0;
            _x40 = @:tmpset0 __tmp__._1;
        };
        var _x41:go.GoUInt64 = (0 : go.GoUInt64);
        var _x42:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x32, _x29, ((_x40 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x41 = @:tmpset0 __tmp__._0;
            _x42 = @:tmpset0 __tmp__._1;
        };
        var _x43:go.GoUInt64 = (0 : go.GoUInt64);
        var _x44:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x30, _x27, ((_x42 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x43 = @:tmpset0 __tmp__._0;
            _x44 = @:tmpset0 __tmp__._1;
        };
        var _x45:go.GoUInt64 = (0 : go.GoUInt64);
        var _x46:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x28, _x25, ((_x44 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x45 = @:tmpset0 __tmp__._0;
            _x46 = @:tmpset0 __tmp__._1;
        };
        var _x48:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x13, _x35, (0i64 : go.GoUInt64));
            _x48 = @:tmpset0 __tmp__._1;
        };
        var _x49:go.GoUInt64 = (0 : go.GoUInt64);
        var _x50:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x15, _x37, ((_x48 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x49 = @:tmpset0 __tmp__._0;
            _x50 = @:tmpset0 __tmp__._1;
        };
        var _x51:go.GoUInt64 = (0 : go.GoUInt64);
        var _x52:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x17, _x39, ((_x50 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x51 = @:tmpset0 __tmp__._0;
            _x52 = @:tmpset0 __tmp__._1;
        };
        var _x53:go.GoUInt64 = (0 : go.GoUInt64);
        var _x54:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x19, _x41, ((_x52 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x53 = @:tmpset0 __tmp__._0;
            _x54 = @:tmpset0 __tmp__._1;
        };
        var _x55:go.GoUInt64 = (0 : go.GoUInt64);
        var _x56:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x21, _x43, ((_x54 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x55 = @:tmpset0 __tmp__._0;
            _x56 = @:tmpset0 __tmp__._1;
        };
        var _x57:go.GoUInt64 = (0 : go.GoUInt64);
        var _x58:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((_x22 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64), _x45, ((_x56 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x57 = @:tmpset0 __tmp__._0;
            _x58 = @:tmpset0 __tmp__._1;
        };
        var _x59:go.GoUInt64 = (0 : go.GoUInt64);
        var _x60:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), ((((_x46 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x26 : go.GoUInt64)), ((_x58 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x59 = @:tmpset0 __tmp__._0;
            _x60 = @:tmpset0 __tmp__._1;
        };
        var _x61:go.GoUInt64 = (0 : go.GoUInt64);
        var _x62:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (8589934592i64 : go.GoUInt64));
            _x62 = @:tmpset0 __tmp__._0;
            _x61 = @:tmpset0 __tmp__._1;
        };
        var _x63:go.GoUInt64 = (0 : go.GoUInt64);
        var _x64:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-8589934592i64 : go.GoUInt64));
            _x64 = @:tmpset0 __tmp__._0;
            _x63 = @:tmpset0 __tmp__._1;
        };
        var _x65:go.GoUInt64 = (0 : go.GoUInt64);
        var _x66:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (8589934592i64 : go.GoUInt64));
            _x66 = @:tmpset0 __tmp__._0;
            _x65 = @:tmpset0 __tmp__._1;
        };
        var _x67:go.GoUInt64 = (0 : go.GoUInt64);
        var _x68:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-8589934591i64 : go.GoUInt64));
            _x68 = @:tmpset0 __tmp__._0;
            _x67 = @:tmpset0 __tmp__._1;
        };
        var _x69:go.GoUInt64 = (0 : go.GoUInt64);
        var _x70:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x68, _x65, (0i64 : go.GoUInt64));
            _x69 = @:tmpset0 __tmp__._0;
            _x70 = @:tmpset0 __tmp__._1;
        };
        var _x71:go.GoUInt64 = (0 : go.GoUInt64);
        var _x72:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x66, _x63, ((_x70 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x71 = @:tmpset0 __tmp__._0;
            _x72 = @:tmpset0 __tmp__._1;
        };
        var _x73:go.GoUInt64 = (0 : go.GoUInt64);
        var _x74:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x64, _x61, ((_x72 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x73 = @:tmpset0 __tmp__._0;
            _x74 = @:tmpset0 __tmp__._1;
        };
        var _x75:go.GoUInt64 = (0 : go.GoUInt64);
        var _x76:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x62, _x1, ((_x74 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x75 = @:tmpset0 __tmp__._0;
            _x76 = @:tmpset0 __tmp__._1;
        };
        var _x77:go.GoUInt64 = (0 : go.GoUInt64);
        var _x78:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x49, _x67, (0i64 : go.GoUInt64));
            _x77 = @:tmpset0 __tmp__._0;
            _x78 = @:tmpset0 __tmp__._1;
        };
        var _x79:go.GoUInt64 = (0 : go.GoUInt64);
        var _x80:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x51, _x69, ((_x78 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x79 = @:tmpset0 __tmp__._0;
            _x80 = @:tmpset0 __tmp__._1;
        };
        var _x81:go.GoUInt64 = (0 : go.GoUInt64);
        var _x82:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x53, _x71, ((_x80 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x81 = @:tmpset0 __tmp__._0;
            _x82 = @:tmpset0 __tmp__._1;
        };
        var _x83:go.GoUInt64 = (0 : go.GoUInt64);
        var _x84:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x55, _x73, ((_x82 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x83 = @:tmpset0 __tmp__._0;
            _x84 = @:tmpset0 __tmp__._1;
        };
        var _x85:go.GoUInt64 = (0 : go.GoUInt64);
        var _x86:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x57, _x75, ((_x84 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x85 = @:tmpset0 __tmp__._0;
            _x86 = @:tmpset0 __tmp__._1;
        };
        var _x87:go.GoUInt64 = (0 : go.GoUInt64);
        var _x88:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x59, ((_x76 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64), ((_x86 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x87 = @:tmpset0 __tmp__._0;
            _x88 = @:tmpset0 __tmp__._1;
        };
        var _x89:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x77, (4294967297i64 : go.GoUInt64));
            _x89 = @:tmpset0 __tmp__._1;
        };
        var _x91:go.GoUInt64 = (0 : go.GoUInt64);
        var _x92:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x89, (-1i64 : go.GoUInt64));
            _x92 = @:tmpset0 __tmp__._0;
            _x91 = @:tmpset0 __tmp__._1;
        };
        var _x93:go.GoUInt64 = (0 : go.GoUInt64);
        var _x94:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x89, (-1i64 : go.GoUInt64));
            _x94 = @:tmpset0 __tmp__._0;
            _x93 = @:tmpset0 __tmp__._1;
        };
        var _x95:go.GoUInt64 = (0 : go.GoUInt64);
        var _x96:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x89, (-1i64 : go.GoUInt64));
            _x96 = @:tmpset0 __tmp__._0;
            _x95 = @:tmpset0 __tmp__._1;
        };
        var _x97:go.GoUInt64 = (0 : go.GoUInt64);
        var _x98:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x89, (-2i64 : go.GoUInt64));
            _x98 = @:tmpset0 __tmp__._0;
            _x97 = @:tmpset0 __tmp__._1;
        };
        var _x99:go.GoUInt64 = (0 : go.GoUInt64);
        var _x100:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x89, (-4294967296i64 : go.GoUInt64));
            _x100 = @:tmpset0 __tmp__._0;
            _x99 = @:tmpset0 __tmp__._1;
        };
        var _x101:go.GoUInt64 = (0 : go.GoUInt64);
        var _x102:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x89, (4294967295i64 : go.GoUInt64));
            _x102 = @:tmpset0 __tmp__._0;
            _x101 = @:tmpset0 __tmp__._1;
        };
        var _x103:go.GoUInt64 = (0 : go.GoUInt64);
        var _x104:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x102, _x99, (0i64 : go.GoUInt64));
            _x103 = @:tmpset0 __tmp__._0;
            _x104 = @:tmpset0 __tmp__._1;
        };
        var _x105:go.GoUInt64 = (0 : go.GoUInt64);
        var _x106:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x100, _x97, ((_x104 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x105 = @:tmpset0 __tmp__._0;
            _x106 = @:tmpset0 __tmp__._1;
        };
        var _x107:go.GoUInt64 = (0 : go.GoUInt64);
        var _x108:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x98, _x95, ((_x106 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x107 = @:tmpset0 __tmp__._0;
            _x108 = @:tmpset0 __tmp__._1;
        };
        var _x109:go.GoUInt64 = (0 : go.GoUInt64);
        var _x110:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x96, _x93, ((_x108 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x109 = @:tmpset0 __tmp__._0;
            _x110 = @:tmpset0 __tmp__._1;
        };
        var _x111:go.GoUInt64 = (0 : go.GoUInt64);
        var _x112:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x94, _x91, ((_x110 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x111 = @:tmpset0 __tmp__._0;
            _x112 = @:tmpset0 __tmp__._1;
        };
        var _x114:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x77, _x101, (0i64 : go.GoUInt64));
            _x114 = @:tmpset0 __tmp__._1;
        };
        var _x115:go.GoUInt64 = (0 : go.GoUInt64);
        var _x116:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x79, _x103, ((_x114 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x115 = @:tmpset0 __tmp__._0;
            _x116 = @:tmpset0 __tmp__._1;
        };
        var _x117:go.GoUInt64 = (0 : go.GoUInt64);
        var _x118:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x81, _x105, ((_x116 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x117 = @:tmpset0 __tmp__._0;
            _x118 = @:tmpset0 __tmp__._1;
        };
        var _x119:go.GoUInt64 = (0 : go.GoUInt64);
        var _x120:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x83, _x107, ((_x118 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x119 = @:tmpset0 __tmp__._0;
            _x120 = @:tmpset0 __tmp__._1;
        };
        var _x121:go.GoUInt64 = (0 : go.GoUInt64);
        var _x122:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x85, _x109, ((_x120 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x121 = @:tmpset0 __tmp__._0;
            _x122 = @:tmpset0 __tmp__._1;
        };
        var _x123:go.GoUInt64 = (0 : go.GoUInt64);
        var _x124:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x87, _x111, ((_x122 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x123 = @:tmpset0 __tmp__._0;
            _x124 = @:tmpset0 __tmp__._1;
        };
        var _x125:go.GoUInt64 = (0 : go.GoUInt64);
        var _x126:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x88 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + ((_x60 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) : go.GoUInt64)), ((((_x112 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x92 : go.GoUInt64)), ((_x124 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x125 = @:tmpset0 __tmp__._0;
            _x126 = @:tmpset0 __tmp__._1;
        };
        var _x127:go.GoUInt64 = (0 : go.GoUInt64);
        var _x128:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, (8589934592i64 : go.GoUInt64));
            _x128 = @:tmpset0 __tmp__._0;
            _x127 = @:tmpset0 __tmp__._1;
        };
        var _x129:go.GoUInt64 = (0 : go.GoUInt64);
        var _x130:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, (-8589934592i64 : go.GoUInt64));
            _x130 = @:tmpset0 __tmp__._0;
            _x129 = @:tmpset0 __tmp__._1;
        };
        var _x131:go.GoUInt64 = (0 : go.GoUInt64);
        var _x132:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, (8589934592i64 : go.GoUInt64));
            _x132 = @:tmpset0 __tmp__._0;
            _x131 = @:tmpset0 __tmp__._1;
        };
        var _x133:go.GoUInt64 = (0 : go.GoUInt64);
        var _x134:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, (-8589934591i64 : go.GoUInt64));
            _x134 = @:tmpset0 __tmp__._0;
            _x133 = @:tmpset0 __tmp__._1;
        };
        var _x135:go.GoUInt64 = (0 : go.GoUInt64);
        var _x136:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x134, _x131, (0i64 : go.GoUInt64));
            _x135 = @:tmpset0 __tmp__._0;
            _x136 = @:tmpset0 __tmp__._1;
        };
        var _x137:go.GoUInt64 = (0 : go.GoUInt64);
        var _x138:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x132, _x129, ((_x136 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x137 = @:tmpset0 __tmp__._0;
            _x138 = @:tmpset0 __tmp__._1;
        };
        var _x139:go.GoUInt64 = (0 : go.GoUInt64);
        var _x140:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x130, _x127, ((_x138 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x139 = @:tmpset0 __tmp__._0;
            _x140 = @:tmpset0 __tmp__._1;
        };
        var _x141:go.GoUInt64 = (0 : go.GoUInt64);
        var _x142:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x128, _x2, ((_x140 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x141 = @:tmpset0 __tmp__._0;
            _x142 = @:tmpset0 __tmp__._1;
        };
        var _x143:go.GoUInt64 = (0 : go.GoUInt64);
        var _x144:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x115, _x133, (0i64 : go.GoUInt64));
            _x143 = @:tmpset0 __tmp__._0;
            _x144 = @:tmpset0 __tmp__._1;
        };
        var _x145:go.GoUInt64 = (0 : go.GoUInt64);
        var _x146:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x117, _x135, ((_x144 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x145 = @:tmpset0 __tmp__._0;
            _x146 = @:tmpset0 __tmp__._1;
        };
        var _x147:go.GoUInt64 = (0 : go.GoUInt64);
        var _x148:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x119, _x137, ((_x146 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x147 = @:tmpset0 __tmp__._0;
            _x148 = @:tmpset0 __tmp__._1;
        };
        var _x149:go.GoUInt64 = (0 : go.GoUInt64);
        var _x150:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x121, _x139, ((_x148 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x149 = @:tmpset0 __tmp__._0;
            _x150 = @:tmpset0 __tmp__._1;
        };
        var _x151:go.GoUInt64 = (0 : go.GoUInt64);
        var _x152:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x123, _x141, ((_x150 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x151 = @:tmpset0 __tmp__._0;
            _x152 = @:tmpset0 __tmp__._1;
        };
        var _x153:go.GoUInt64 = (0 : go.GoUInt64);
        var _x154:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x125, ((_x142 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64), ((_x152 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x153 = @:tmpset0 __tmp__._0;
            _x154 = @:tmpset0 __tmp__._1;
        };
        var _x155:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x143, (4294967297i64 : go.GoUInt64));
            _x155 = @:tmpset0 __tmp__._1;
        };
        var _x157:go.GoUInt64 = (0 : go.GoUInt64);
        var _x158:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x155, (-1i64 : go.GoUInt64));
            _x158 = @:tmpset0 __tmp__._0;
            _x157 = @:tmpset0 __tmp__._1;
        };
        var _x159:go.GoUInt64 = (0 : go.GoUInt64);
        var _x160:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x155, (-1i64 : go.GoUInt64));
            _x160 = @:tmpset0 __tmp__._0;
            _x159 = @:tmpset0 __tmp__._1;
        };
        var _x161:go.GoUInt64 = (0 : go.GoUInt64);
        var _x162:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x155, (-1i64 : go.GoUInt64));
            _x162 = @:tmpset0 __tmp__._0;
            _x161 = @:tmpset0 __tmp__._1;
        };
        var _x163:go.GoUInt64 = (0 : go.GoUInt64);
        var _x164:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x155, (-2i64 : go.GoUInt64));
            _x164 = @:tmpset0 __tmp__._0;
            _x163 = @:tmpset0 __tmp__._1;
        };
        var _x165:go.GoUInt64 = (0 : go.GoUInt64);
        var _x166:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x155, (-4294967296i64 : go.GoUInt64));
            _x166 = @:tmpset0 __tmp__._0;
            _x165 = @:tmpset0 __tmp__._1;
        };
        var _x167:go.GoUInt64 = (0 : go.GoUInt64);
        var _x168:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x155, (4294967295i64 : go.GoUInt64));
            _x168 = @:tmpset0 __tmp__._0;
            _x167 = @:tmpset0 __tmp__._1;
        };
        var _x169:go.GoUInt64 = (0 : go.GoUInt64);
        var _x170:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x168, _x165, (0i64 : go.GoUInt64));
            _x169 = @:tmpset0 __tmp__._0;
            _x170 = @:tmpset0 __tmp__._1;
        };
        var _x171:go.GoUInt64 = (0 : go.GoUInt64);
        var _x172:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x166, _x163, ((_x170 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x171 = @:tmpset0 __tmp__._0;
            _x172 = @:tmpset0 __tmp__._1;
        };
        var _x173:go.GoUInt64 = (0 : go.GoUInt64);
        var _x174:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x164, _x161, ((_x172 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x173 = @:tmpset0 __tmp__._0;
            _x174 = @:tmpset0 __tmp__._1;
        };
        var _x175:go.GoUInt64 = (0 : go.GoUInt64);
        var _x176:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x162, _x159, ((_x174 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x175 = @:tmpset0 __tmp__._0;
            _x176 = @:tmpset0 __tmp__._1;
        };
        var _x177:go.GoUInt64 = (0 : go.GoUInt64);
        var _x178:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x160, _x157, ((_x176 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x177 = @:tmpset0 __tmp__._0;
            _x178 = @:tmpset0 __tmp__._1;
        };
        var _x180:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x143, _x167, (0i64 : go.GoUInt64));
            _x180 = @:tmpset0 __tmp__._1;
        };
        var _x181:go.GoUInt64 = (0 : go.GoUInt64);
        var _x182:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x145, _x169, ((_x180 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x181 = @:tmpset0 __tmp__._0;
            _x182 = @:tmpset0 __tmp__._1;
        };
        var _x183:go.GoUInt64 = (0 : go.GoUInt64);
        var _x184:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x147, _x171, ((_x182 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x183 = @:tmpset0 __tmp__._0;
            _x184 = @:tmpset0 __tmp__._1;
        };
        var _x185:go.GoUInt64 = (0 : go.GoUInt64);
        var _x186:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x149, _x173, ((_x184 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x185 = @:tmpset0 __tmp__._0;
            _x186 = @:tmpset0 __tmp__._1;
        };
        var _x187:go.GoUInt64 = (0 : go.GoUInt64);
        var _x188:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x151, _x175, ((_x186 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x187 = @:tmpset0 __tmp__._0;
            _x188 = @:tmpset0 __tmp__._1;
        };
        var _x189:go.GoUInt64 = (0 : go.GoUInt64);
        var _x190:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x153, _x177, ((_x188 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x189 = @:tmpset0 __tmp__._0;
            _x190 = @:tmpset0 __tmp__._1;
        };
        var _x191:go.GoUInt64 = (0 : go.GoUInt64);
        var _x192:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x154 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + ((_x126 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) : go.GoUInt64)), ((((_x178 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x158 : go.GoUInt64)), ((_x190 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x191 = @:tmpset0 __tmp__._0;
            _x192 = @:tmpset0 __tmp__._1;
        };
        var _x193:go.GoUInt64 = (0 : go.GoUInt64);
        var _x194:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, (8589934592i64 : go.GoUInt64));
            _x194 = @:tmpset0 __tmp__._0;
            _x193 = @:tmpset0 __tmp__._1;
        };
        var _x195:go.GoUInt64 = (0 : go.GoUInt64);
        var _x196:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, (-8589934592i64 : go.GoUInt64));
            _x196 = @:tmpset0 __tmp__._0;
            _x195 = @:tmpset0 __tmp__._1;
        };
        var _x197:go.GoUInt64 = (0 : go.GoUInt64);
        var _x198:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, (8589934592i64 : go.GoUInt64));
            _x198 = @:tmpset0 __tmp__._0;
            _x197 = @:tmpset0 __tmp__._1;
        };
        var _x199:go.GoUInt64 = (0 : go.GoUInt64);
        var _x200:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, (-8589934591i64 : go.GoUInt64));
            _x200 = @:tmpset0 __tmp__._0;
            _x199 = @:tmpset0 __tmp__._1;
        };
        var _x201:go.GoUInt64 = (0 : go.GoUInt64);
        var _x202:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x200, _x197, (0i64 : go.GoUInt64));
            _x201 = @:tmpset0 __tmp__._0;
            _x202 = @:tmpset0 __tmp__._1;
        };
        var _x203:go.GoUInt64 = (0 : go.GoUInt64);
        var _x204:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x198, _x195, ((_x202 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x203 = @:tmpset0 __tmp__._0;
            _x204 = @:tmpset0 __tmp__._1;
        };
        var _x205:go.GoUInt64 = (0 : go.GoUInt64);
        var _x206:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x196, _x193, ((_x204 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x205 = @:tmpset0 __tmp__._0;
            _x206 = @:tmpset0 __tmp__._1;
        };
        var _x207:go.GoUInt64 = (0 : go.GoUInt64);
        var _x208:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x194, _x3, ((_x206 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x207 = @:tmpset0 __tmp__._0;
            _x208 = @:tmpset0 __tmp__._1;
        };
        var _x209:go.GoUInt64 = (0 : go.GoUInt64);
        var _x210:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x181, _x199, (0i64 : go.GoUInt64));
            _x209 = @:tmpset0 __tmp__._0;
            _x210 = @:tmpset0 __tmp__._1;
        };
        var _x211:go.GoUInt64 = (0 : go.GoUInt64);
        var _x212:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x183, _x201, ((_x210 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x211 = @:tmpset0 __tmp__._0;
            _x212 = @:tmpset0 __tmp__._1;
        };
        var _x213:go.GoUInt64 = (0 : go.GoUInt64);
        var _x214:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x185, _x203, ((_x212 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x213 = @:tmpset0 __tmp__._0;
            _x214 = @:tmpset0 __tmp__._1;
        };
        var _x215:go.GoUInt64 = (0 : go.GoUInt64);
        var _x216:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x187, _x205, ((_x214 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x215 = @:tmpset0 __tmp__._0;
            _x216 = @:tmpset0 __tmp__._1;
        };
        var _x217:go.GoUInt64 = (0 : go.GoUInt64);
        var _x218:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x189, _x207, ((_x216 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x217 = @:tmpset0 __tmp__._0;
            _x218 = @:tmpset0 __tmp__._1;
        };
        var _x219:go.GoUInt64 = (0 : go.GoUInt64);
        var _x220:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x191, ((_x208 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64), ((_x218 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x219 = @:tmpset0 __tmp__._0;
            _x220 = @:tmpset0 __tmp__._1;
        };
        var _x221:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x209, (4294967297i64 : go.GoUInt64));
            _x221 = @:tmpset0 __tmp__._1;
        };
        var _x223:go.GoUInt64 = (0 : go.GoUInt64);
        var _x224:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x221, (-1i64 : go.GoUInt64));
            _x224 = @:tmpset0 __tmp__._0;
            _x223 = @:tmpset0 __tmp__._1;
        };
        var _x225:go.GoUInt64 = (0 : go.GoUInt64);
        var _x226:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x221, (-1i64 : go.GoUInt64));
            _x226 = @:tmpset0 __tmp__._0;
            _x225 = @:tmpset0 __tmp__._1;
        };
        var _x227:go.GoUInt64 = (0 : go.GoUInt64);
        var _x228:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x221, (-1i64 : go.GoUInt64));
            _x228 = @:tmpset0 __tmp__._0;
            _x227 = @:tmpset0 __tmp__._1;
        };
        var _x229:go.GoUInt64 = (0 : go.GoUInt64);
        var _x230:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x221, (-2i64 : go.GoUInt64));
            _x230 = @:tmpset0 __tmp__._0;
            _x229 = @:tmpset0 __tmp__._1;
        };
        var _x231:go.GoUInt64 = (0 : go.GoUInt64);
        var _x232:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x221, (-4294967296i64 : go.GoUInt64));
            _x232 = @:tmpset0 __tmp__._0;
            _x231 = @:tmpset0 __tmp__._1;
        };
        var _x233:go.GoUInt64 = (0 : go.GoUInt64);
        var _x234:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x221, (4294967295i64 : go.GoUInt64));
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
        var _x246:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x209, _x233, (0i64 : go.GoUInt64));
            _x246 = @:tmpset0 __tmp__._1;
        };
        var _x247:go.GoUInt64 = (0 : go.GoUInt64);
        var _x248:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x211, _x235, ((_x246 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x247 = @:tmpset0 __tmp__._0;
            _x248 = @:tmpset0 __tmp__._1;
        };
        var _x249:go.GoUInt64 = (0 : go.GoUInt64);
        var _x250:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x213, _x237, ((_x248 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x249 = @:tmpset0 __tmp__._0;
            _x250 = @:tmpset0 __tmp__._1;
        };
        var _x251:go.GoUInt64 = (0 : go.GoUInt64);
        var _x252:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x215, _x239, ((_x250 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x251 = @:tmpset0 __tmp__._0;
            _x252 = @:tmpset0 __tmp__._1;
        };
        var _x253:go.GoUInt64 = (0 : go.GoUInt64);
        var _x254:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x217, _x241, ((_x252 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x253 = @:tmpset0 __tmp__._0;
            _x254 = @:tmpset0 __tmp__._1;
        };
        var _x255:go.GoUInt64 = (0 : go.GoUInt64);
        var _x256:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x219, _x243, ((_x254 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x255 = @:tmpset0 __tmp__._0;
            _x256 = @:tmpset0 __tmp__._1;
        };
        var _x257:go.GoUInt64 = (0 : go.GoUInt64);
        var _x258:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x220 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + ((_x192 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) : go.GoUInt64)), ((((_x244 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x224 : go.GoUInt64)), ((_x256 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x257 = @:tmpset0 __tmp__._0;
            _x258 = @:tmpset0 __tmp__._1;
        };
        var _x259:go.GoUInt64 = (0 : go.GoUInt64);
        var _x260:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, (8589934592i64 : go.GoUInt64));
            _x260 = @:tmpset0 __tmp__._0;
            _x259 = @:tmpset0 __tmp__._1;
        };
        var _x261:go.GoUInt64 = (0 : go.GoUInt64);
        var _x262:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, (-8589934592i64 : go.GoUInt64));
            _x262 = @:tmpset0 __tmp__._0;
            _x261 = @:tmpset0 __tmp__._1;
        };
        var _x263:go.GoUInt64 = (0 : go.GoUInt64);
        var _x264:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, (8589934592i64 : go.GoUInt64));
            _x264 = @:tmpset0 __tmp__._0;
            _x263 = @:tmpset0 __tmp__._1;
        };
        var _x265:go.GoUInt64 = (0 : go.GoUInt64);
        var _x266:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, (-8589934591i64 : go.GoUInt64));
            _x266 = @:tmpset0 __tmp__._0;
            _x265 = @:tmpset0 __tmp__._1;
        };
        var _x267:go.GoUInt64 = (0 : go.GoUInt64);
        var _x268:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x266, _x263, (0i64 : go.GoUInt64));
            _x267 = @:tmpset0 __tmp__._0;
            _x268 = @:tmpset0 __tmp__._1;
        };
        var _x269:go.GoUInt64 = (0 : go.GoUInt64);
        var _x270:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x264, _x261, ((_x268 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x269 = @:tmpset0 __tmp__._0;
            _x270 = @:tmpset0 __tmp__._1;
        };
        var _x271:go.GoUInt64 = (0 : go.GoUInt64);
        var _x272:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x262, _x259, ((_x270 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x271 = @:tmpset0 __tmp__._0;
            _x272 = @:tmpset0 __tmp__._1;
        };
        var _x273:go.GoUInt64 = (0 : go.GoUInt64);
        var _x274:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x260, _x4, ((_x272 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x273 = @:tmpset0 __tmp__._0;
            _x274 = @:tmpset0 __tmp__._1;
        };
        var _x275:go.GoUInt64 = (0 : go.GoUInt64);
        var _x276:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x247, _x265, (0i64 : go.GoUInt64));
            _x275 = @:tmpset0 __tmp__._0;
            _x276 = @:tmpset0 __tmp__._1;
        };
        var _x277:go.GoUInt64 = (0 : go.GoUInt64);
        var _x278:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x249, _x267, ((_x276 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x277 = @:tmpset0 __tmp__._0;
            _x278 = @:tmpset0 __tmp__._1;
        };
        var _x279:go.GoUInt64 = (0 : go.GoUInt64);
        var _x280:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x251, _x269, ((_x278 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x279 = @:tmpset0 __tmp__._0;
            _x280 = @:tmpset0 __tmp__._1;
        };
        var _x281:go.GoUInt64 = (0 : go.GoUInt64);
        var _x282:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x253, _x271, ((_x280 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x281 = @:tmpset0 __tmp__._0;
            _x282 = @:tmpset0 __tmp__._1;
        };
        var _x283:go.GoUInt64 = (0 : go.GoUInt64);
        var _x284:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x255, _x273, ((_x282 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x283 = @:tmpset0 __tmp__._0;
            _x284 = @:tmpset0 __tmp__._1;
        };
        var _x285:go.GoUInt64 = (0 : go.GoUInt64);
        var _x286:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x257, ((_x274 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64), ((_x284 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x285 = @:tmpset0 __tmp__._0;
            _x286 = @:tmpset0 __tmp__._1;
        };
        var _x287:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x275, (4294967297i64 : go.GoUInt64));
            _x287 = @:tmpset0 __tmp__._1;
        };
        var _x289:go.GoUInt64 = (0 : go.GoUInt64);
        var _x290:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x287, (-1i64 : go.GoUInt64));
            _x290 = @:tmpset0 __tmp__._0;
            _x289 = @:tmpset0 __tmp__._1;
        };
        var _x291:go.GoUInt64 = (0 : go.GoUInt64);
        var _x292:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x287, (-1i64 : go.GoUInt64));
            _x292 = @:tmpset0 __tmp__._0;
            _x291 = @:tmpset0 __tmp__._1;
        };
        var _x293:go.GoUInt64 = (0 : go.GoUInt64);
        var _x294:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x287, (-1i64 : go.GoUInt64));
            _x294 = @:tmpset0 __tmp__._0;
            _x293 = @:tmpset0 __tmp__._1;
        };
        var _x295:go.GoUInt64 = (0 : go.GoUInt64);
        var _x296:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x287, (-2i64 : go.GoUInt64));
            _x296 = @:tmpset0 __tmp__._0;
            _x295 = @:tmpset0 __tmp__._1;
        };
        var _x297:go.GoUInt64 = (0 : go.GoUInt64);
        var _x298:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x287, (-4294967296i64 : go.GoUInt64));
            _x298 = @:tmpset0 __tmp__._0;
            _x297 = @:tmpset0 __tmp__._1;
        };
        var _x299:go.GoUInt64 = (0 : go.GoUInt64);
        var _x300:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x287, (4294967295i64 : go.GoUInt64));
            _x300 = @:tmpset0 __tmp__._0;
            _x299 = @:tmpset0 __tmp__._1;
        };
        var _x301:go.GoUInt64 = (0 : go.GoUInt64);
        var _x302:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x300, _x297, (0i64 : go.GoUInt64));
            _x301 = @:tmpset0 __tmp__._0;
            _x302 = @:tmpset0 __tmp__._1;
        };
        var _x303:go.GoUInt64 = (0 : go.GoUInt64);
        var _x304:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x298, _x295, ((_x302 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x303 = @:tmpset0 __tmp__._0;
            _x304 = @:tmpset0 __tmp__._1;
        };
        var _x305:go.GoUInt64 = (0 : go.GoUInt64);
        var _x306:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x296, _x293, ((_x304 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x305 = @:tmpset0 __tmp__._0;
            _x306 = @:tmpset0 __tmp__._1;
        };
        var _x307:go.GoUInt64 = (0 : go.GoUInt64);
        var _x308:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x294, _x291, ((_x306 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x307 = @:tmpset0 __tmp__._0;
            _x308 = @:tmpset0 __tmp__._1;
        };
        var _x309:go.GoUInt64 = (0 : go.GoUInt64);
        var _x310:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x292, _x289, ((_x308 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x309 = @:tmpset0 __tmp__._0;
            _x310 = @:tmpset0 __tmp__._1;
        };
        var _x312:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x275, _x299, (0i64 : go.GoUInt64));
            _x312 = @:tmpset0 __tmp__._1;
        };
        var _x313:go.GoUInt64 = (0 : go.GoUInt64);
        var _x314:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x277, _x301, ((_x312 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x313 = @:tmpset0 __tmp__._0;
            _x314 = @:tmpset0 __tmp__._1;
        };
        var _x315:go.GoUInt64 = (0 : go.GoUInt64);
        var _x316:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x279, _x303, ((_x314 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x315 = @:tmpset0 __tmp__._0;
            _x316 = @:tmpset0 __tmp__._1;
        };
        var _x317:go.GoUInt64 = (0 : go.GoUInt64);
        var _x318:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x281, _x305, ((_x316 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x317 = @:tmpset0 __tmp__._0;
            _x318 = @:tmpset0 __tmp__._1;
        };
        var _x319:go.GoUInt64 = (0 : go.GoUInt64);
        var _x320:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x283, _x307, ((_x318 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x319 = @:tmpset0 __tmp__._0;
            _x320 = @:tmpset0 __tmp__._1;
        };
        var _x321:go.GoUInt64 = (0 : go.GoUInt64);
        var _x322:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x285, _x309, ((_x320 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x321 = @:tmpset0 __tmp__._0;
            _x322 = @:tmpset0 __tmp__._1;
        };
        var _x323:go.GoUInt64 = (0 : go.GoUInt64);
        var _x324:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x286 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + ((_x258 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) : go.GoUInt64)), ((((_x310 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x290 : go.GoUInt64)), ((_x322 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x323 = @:tmpset0 __tmp__._0;
            _x324 = @:tmpset0 __tmp__._1;
        };
        var _x325:go.GoUInt64 = (0 : go.GoUInt64);
        var _x326:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, (8589934592i64 : go.GoUInt64));
            _x326 = @:tmpset0 __tmp__._0;
            _x325 = @:tmpset0 __tmp__._1;
        };
        var _x327:go.GoUInt64 = (0 : go.GoUInt64);
        var _x328:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, (-8589934592i64 : go.GoUInt64));
            _x328 = @:tmpset0 __tmp__._0;
            _x327 = @:tmpset0 __tmp__._1;
        };
        var _x329:go.GoUInt64 = (0 : go.GoUInt64);
        var _x330:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, (8589934592i64 : go.GoUInt64));
            _x330 = @:tmpset0 __tmp__._0;
            _x329 = @:tmpset0 __tmp__._1;
        };
        var _x331:go.GoUInt64 = (0 : go.GoUInt64);
        var _x332:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, (-8589934591i64 : go.GoUInt64));
            _x332 = @:tmpset0 __tmp__._0;
            _x331 = @:tmpset0 __tmp__._1;
        };
        var _x333:go.GoUInt64 = (0 : go.GoUInt64);
        var _x334:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x332, _x329, (0i64 : go.GoUInt64));
            _x333 = @:tmpset0 __tmp__._0;
            _x334 = @:tmpset0 __tmp__._1;
        };
        var _x335:go.GoUInt64 = (0 : go.GoUInt64);
        var _x336:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x330, _x327, ((_x334 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x335 = @:tmpset0 __tmp__._0;
            _x336 = @:tmpset0 __tmp__._1;
        };
        var _x337:go.GoUInt64 = (0 : go.GoUInt64);
        var _x338:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x328, _x325, ((_x336 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x337 = @:tmpset0 __tmp__._0;
            _x338 = @:tmpset0 __tmp__._1;
        };
        var _x339:go.GoUInt64 = (0 : go.GoUInt64);
        var _x340:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x326, _x5, ((_x338 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x339 = @:tmpset0 __tmp__._0;
            _x340 = @:tmpset0 __tmp__._1;
        };
        var _x341:go.GoUInt64 = (0 : go.GoUInt64);
        var _x342:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x313, _x331, (0i64 : go.GoUInt64));
            _x341 = @:tmpset0 __tmp__._0;
            _x342 = @:tmpset0 __tmp__._1;
        };
        var _x343:go.GoUInt64 = (0 : go.GoUInt64);
        var _x344:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x315, _x333, ((_x342 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x343 = @:tmpset0 __tmp__._0;
            _x344 = @:tmpset0 __tmp__._1;
        };
        var _x345:go.GoUInt64 = (0 : go.GoUInt64);
        var _x346:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x317, _x335, ((_x344 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x345 = @:tmpset0 __tmp__._0;
            _x346 = @:tmpset0 __tmp__._1;
        };
        var _x347:go.GoUInt64 = (0 : go.GoUInt64);
        var _x348:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x319, _x337, ((_x346 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x347 = @:tmpset0 __tmp__._0;
            _x348 = @:tmpset0 __tmp__._1;
        };
        var _x349:go.GoUInt64 = (0 : go.GoUInt64);
        var _x350:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x321, _x339, ((_x348 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x349 = @:tmpset0 __tmp__._0;
            _x350 = @:tmpset0 __tmp__._1;
        };
        var _x351:go.GoUInt64 = (0 : go.GoUInt64);
        var _x352:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x323, ((_x340 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64), ((_x350 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x351 = @:tmpset0 __tmp__._0;
            _x352 = @:tmpset0 __tmp__._1;
        };
        var _x353:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x341, (4294967297i64 : go.GoUInt64));
            _x353 = @:tmpset0 __tmp__._1;
        };
        var _x355:go.GoUInt64 = (0 : go.GoUInt64);
        var _x356:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x353, (-1i64 : go.GoUInt64));
            _x356 = @:tmpset0 __tmp__._0;
            _x355 = @:tmpset0 __tmp__._1;
        };
        var _x357:go.GoUInt64 = (0 : go.GoUInt64);
        var _x358:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x353, (-1i64 : go.GoUInt64));
            _x358 = @:tmpset0 __tmp__._0;
            _x357 = @:tmpset0 __tmp__._1;
        };
        var _x359:go.GoUInt64 = (0 : go.GoUInt64);
        var _x360:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x353, (-1i64 : go.GoUInt64));
            _x360 = @:tmpset0 __tmp__._0;
            _x359 = @:tmpset0 __tmp__._1;
        };
        var _x361:go.GoUInt64 = (0 : go.GoUInt64);
        var _x362:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x353, (-2i64 : go.GoUInt64));
            _x362 = @:tmpset0 __tmp__._0;
            _x361 = @:tmpset0 __tmp__._1;
        };
        var _x363:go.GoUInt64 = (0 : go.GoUInt64);
        var _x364:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x353, (-4294967296i64 : go.GoUInt64));
            _x364 = @:tmpset0 __tmp__._0;
            _x363 = @:tmpset0 __tmp__._1;
        };
        var _x365:go.GoUInt64 = (0 : go.GoUInt64);
        var _x366:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x353, (4294967295i64 : go.GoUInt64));
            _x366 = @:tmpset0 __tmp__._0;
            _x365 = @:tmpset0 __tmp__._1;
        };
        var _x367:go.GoUInt64 = (0 : go.GoUInt64);
        var _x368:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x366, _x363, (0i64 : go.GoUInt64));
            _x367 = @:tmpset0 __tmp__._0;
            _x368 = @:tmpset0 __tmp__._1;
        };
        var _x369:go.GoUInt64 = (0 : go.GoUInt64);
        var _x370:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x364, _x361, ((_x368 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x369 = @:tmpset0 __tmp__._0;
            _x370 = @:tmpset0 __tmp__._1;
        };
        var _x371:go.GoUInt64 = (0 : go.GoUInt64);
        var _x372:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x362, _x359, ((_x370 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x371 = @:tmpset0 __tmp__._0;
            _x372 = @:tmpset0 __tmp__._1;
        };
        var _x373:go.GoUInt64 = (0 : go.GoUInt64);
        var _x374:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x360, _x357, ((_x372 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x373 = @:tmpset0 __tmp__._0;
            _x374 = @:tmpset0 __tmp__._1;
        };
        var _x375:go.GoUInt64 = (0 : go.GoUInt64);
        var _x376:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x358, _x355, ((_x374 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x375 = @:tmpset0 __tmp__._0;
            _x376 = @:tmpset0 __tmp__._1;
        };
        var _x378:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x341, _x365, (0i64 : go.GoUInt64));
            _x378 = @:tmpset0 __tmp__._1;
        };
        var _x379:go.GoUInt64 = (0 : go.GoUInt64);
        var _x380:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x343, _x367, ((_x378 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x379 = @:tmpset0 __tmp__._0;
            _x380 = @:tmpset0 __tmp__._1;
        };
        var _x381:go.GoUInt64 = (0 : go.GoUInt64);
        var _x382:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x345, _x369, ((_x380 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x381 = @:tmpset0 __tmp__._0;
            _x382 = @:tmpset0 __tmp__._1;
        };
        var _x383:go.GoUInt64 = (0 : go.GoUInt64);
        var _x384:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x347, _x371, ((_x382 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x383 = @:tmpset0 __tmp__._0;
            _x384 = @:tmpset0 __tmp__._1;
        };
        var _x385:go.GoUInt64 = (0 : go.GoUInt64);
        var _x386:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x349, _x373, ((_x384 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x385 = @:tmpset0 __tmp__._0;
            _x386 = @:tmpset0 __tmp__._1;
        };
        var _x387:go.GoUInt64 = (0 : go.GoUInt64);
        var _x388:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x351, _x375, ((_x386 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x387 = @:tmpset0 __tmp__._0;
            _x388 = @:tmpset0 __tmp__._1;
        };
        var _x389:go.GoUInt64 = (0 : go.GoUInt64);
        var _x390:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x352 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + ((_x324 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) : go.GoUInt64)), ((((_x376 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64) + _x356 : go.GoUInt64)), ((_x388 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x389 = @:tmpset0 __tmp__._0;
            _x390 = @:tmpset0 __tmp__._1;
        };
        var _x391:go.GoUInt64 = (0 : go.GoUInt64);
        var _x392:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x379, (4294967295i64 : go.GoUInt64), (0i64 : go.GoUInt64));
            _x391 = @:tmpset0 __tmp__._0;
            _x392 = @:tmpset0 __tmp__._1;
        };
        var _x393:go.GoUInt64 = (0 : go.GoUInt64);
        var _x394:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x381, (-4294967296i64 : go.GoUInt64), ((_x392 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x393 = @:tmpset0 __tmp__._0;
            _x394 = @:tmpset0 __tmp__._1;
        };
        var _x395:go.GoUInt64 = (0 : go.GoUInt64);
        var _x396:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x383, (-2i64 : go.GoUInt64), ((_x394 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x395 = @:tmpset0 __tmp__._0;
            _x396 = @:tmpset0 __tmp__._1;
        };
        var _x397:go.GoUInt64 = (0 : go.GoUInt64);
        var _x398:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x385, (-1i64 : go.GoUInt64), ((_x396 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x397 = @:tmpset0 __tmp__._0;
            _x398 = @:tmpset0 __tmp__._1;
        };
        var _x399:go.GoUInt64 = (0 : go.GoUInt64);
        var _x400:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x387, (-1i64 : go.GoUInt64), ((_x398 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x399 = @:tmpset0 __tmp__._0;
            _x400 = @:tmpset0 __tmp__._1;
        };
        var _x401:go.GoUInt64 = (0 : go.GoUInt64);
        var _x402:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x389, (-1i64 : go.GoUInt64), ((_x400 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x401 = @:tmpset0 __tmp__._0;
            _x402 = @:tmpset0 __tmp__._1;
        };
        var _x404:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(((_x390 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64), (0i64 : go.GoUInt64), ((_x402 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1) : go.GoUInt64));
            _x404 = @:tmpset0 __tmp__._1;
        };
        var _x405:go.GoUInt64 = (0 : go.GoUInt64), _x405__pointer__ = go.Go.pointer(_x405);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2708"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x405__pointer__, (_x404 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x391, _x379);
        var _x406:go.GoUInt64 = (0 : go.GoUInt64), _x406__pointer__ = go.Go.pointer(_x406);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2710"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x406__pointer__, (_x404 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x393, _x381);
        var _x407:go.GoUInt64 = (0 : go.GoUInt64), _x407__pointer__ = go.Go.pointer(_x407);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2712"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x407__pointer__, (_x404 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x395, _x383);
        var _x408:go.GoUInt64 = (0 : go.GoUInt64), _x408__pointer__ = go.Go.pointer(_x408);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2714"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x408__pointer__, (_x404 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x397, _x385);
        var _x409:go.GoUInt64 = (0 : go.GoUInt64), _x409__pointer__ = go.Go.pointer(_x409);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2716"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x409__pointer__, (_x404 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x399, _x387);
        var _x410:go.GoUInt64 = (0 : go.GoUInt64), _x410__pointer__ = go.Go.pointer(_x410);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_fiat64.go#L2718"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384cmovznzu64._p384CmovznzU64(_x410__pointer__, (_x404 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), _x401, _x389);
        _out1[(0 : go.GoInt)] = _x405;
        _out1[(1 : go.GoInt)] = _x406;
        _out1[(2 : go.GoInt)] = _x407;
        _out1[(3 : go.GoInt)] = _x408;
        _out1[(4 : go.GoInt)] = _x409;
        _out1[(5 : go.GoInt)] = _x410;
    }
