package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p224Mul(_out1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>, _arg1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>, _arg2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>):Void {
        var _x1 = (_arg1[(1 : go.GoInt)] : go.GoUInt64);
        var _x2 = (_arg1[(2 : go.GoInt)] : go.GoUInt64);
        var _x3 = (_arg1[(3 : go.GoInt)] : go.GoUInt64);
        var _x4 = (_arg1[(0 : go.GoInt)] : go.GoUInt64);
        var _x5:go.GoUInt64 = (0 : go.GoUInt64);
        var _x6:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(3 : go.GoInt)]);
            _x6 = @:tmpset0 __tmp__._0;
            _x5 = @:tmpset0 __tmp__._1;
        };
        var _x7:go.GoUInt64 = (0 : go.GoUInt64);
        var _x8:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(2 : go.GoInt)]);
            _x8 = @:tmpset0 __tmp__._0;
            _x7 = @:tmpset0 __tmp__._1;
        };
        var _x9:go.GoUInt64 = (0 : go.GoUInt64);
        var _x10:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(1 : go.GoInt)]);
            _x10 = @:tmpset0 __tmp__._0;
            _x9 = @:tmpset0 __tmp__._1;
        };
        var _x11:go.GoUInt64 = (0 : go.GoUInt64);
        var _x12:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(0 : go.GoInt)]);
            _x12 = @:tmpset0 __tmp__._0;
            _x11 = @:tmpset0 __tmp__._1;
        };
        var _x13:go.GoUInt64 = (0 : go.GoUInt64);
        var _x14:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x12, _x9, (0i64 : go.GoUInt64));
            _x13 = @:tmpset0 __tmp__._0;
            _x14 = @:tmpset0 __tmp__._1;
        };
        var _x15:go.GoUInt64 = (0 : go.GoUInt64);
        var _x16:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x10, _x7, ((_x14 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x15 = @:tmpset0 __tmp__._0;
            _x16 = @:tmpset0 __tmp__._1;
        };
        var _x17:go.GoUInt64 = (0 : go.GoUInt64);
        var _x18:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x8, _x5, ((_x16 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x17 = @:tmpset0 __tmp__._0;
            _x18 = @:tmpset0 __tmp__._1;
        };
        var _x19 = ((((_x18 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x6 : go.GoUInt64) : go.GoUInt64);
        var _x20:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x11, (-1i64 : go.GoUInt64));
            _x20 = @:tmpset0 __tmp__._1;
        };
        var _x22:go.GoUInt64 = (0 : go.GoUInt64);
        var _x23:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x20, (4294967295i64 : go.GoUInt64));
            _x23 = @:tmpset0 __tmp__._0;
            _x22 = @:tmpset0 __tmp__._1;
        };
        var _x24:go.GoUInt64 = (0 : go.GoUInt64);
        var _x25:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x20, (-1i64 : go.GoUInt64));
            _x25 = @:tmpset0 __tmp__._0;
            _x24 = @:tmpset0 __tmp__._1;
        };
        var _x26:go.GoUInt64 = (0 : go.GoUInt64);
        var _x27:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x20, (-4294967296i64 : go.GoUInt64));
            _x27 = @:tmpset0 __tmp__._0;
            _x26 = @:tmpset0 __tmp__._1;
        };
        var _x28:go.GoUInt64 = (0 : go.GoUInt64);
        var _x29:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x27, _x24, (0i64 : go.GoUInt64));
            _x28 = @:tmpset0 __tmp__._0;
            _x29 = @:tmpset0 __tmp__._1;
        };
        var _x30:go.GoUInt64 = (0 : go.GoUInt64);
        var _x31:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x25, _x22, ((_x29 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x30 = @:tmpset0 __tmp__._0;
            _x31 = @:tmpset0 __tmp__._1;
        };
        var _x32 = ((((_x31 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x23 : go.GoUInt64) : go.GoUInt64);
        var _x34:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x11, _x20, (0i64 : go.GoUInt64));
            _x34 = @:tmpset0 __tmp__._1;
        };
        var _x35:go.GoUInt64 = (0 : go.GoUInt64);
        var _x36:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x13, _x26, ((_x34 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x35 = @:tmpset0 __tmp__._0;
            _x36 = @:tmpset0 __tmp__._1;
        };
        var _x37:go.GoUInt64 = (0 : go.GoUInt64);
        var _x38:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x15, _x28, ((_x36 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x37 = @:tmpset0 __tmp__._0;
            _x38 = @:tmpset0 __tmp__._1;
        };
        var _x39:go.GoUInt64 = (0 : go.GoUInt64);
        var _x40:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x17, _x30, ((_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x39 = @:tmpset0 __tmp__._0;
            _x40 = @:tmpset0 __tmp__._1;
        };
        var _x41:go.GoUInt64 = (0 : go.GoUInt64);
        var _x42:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x19, _x32, ((_x40 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x41 = @:tmpset0 __tmp__._0;
            _x42 = @:tmpset0 __tmp__._1;
        };
        var _x43:go.GoUInt64 = (0 : go.GoUInt64);
        var _x44:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(3 : go.GoInt)]);
            _x44 = @:tmpset0 __tmp__._0;
            _x43 = @:tmpset0 __tmp__._1;
        };
        var _x45:go.GoUInt64 = (0 : go.GoUInt64);
        var _x46:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(2 : go.GoInt)]);
            _x46 = @:tmpset0 __tmp__._0;
            _x45 = @:tmpset0 __tmp__._1;
        };
        var _x47:go.GoUInt64 = (0 : go.GoUInt64);
        var _x48:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(1 : go.GoInt)]);
            _x48 = @:tmpset0 __tmp__._0;
            _x47 = @:tmpset0 __tmp__._1;
        };
        var _x49:go.GoUInt64 = (0 : go.GoUInt64);
        var _x50:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(0 : go.GoInt)]);
            _x50 = @:tmpset0 __tmp__._0;
            _x49 = @:tmpset0 __tmp__._1;
        };
        var _x51:go.GoUInt64 = (0 : go.GoUInt64);
        var _x52:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x50, _x47, (0i64 : go.GoUInt64));
            _x51 = @:tmpset0 __tmp__._0;
            _x52 = @:tmpset0 __tmp__._1;
        };
        var _x53:go.GoUInt64 = (0 : go.GoUInt64);
        var _x54:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x48, _x45, ((_x52 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x53 = @:tmpset0 __tmp__._0;
            _x54 = @:tmpset0 __tmp__._1;
        };
        var _x55:go.GoUInt64 = (0 : go.GoUInt64);
        var _x56:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x46, _x43, ((_x54 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x55 = @:tmpset0 __tmp__._0;
            _x56 = @:tmpset0 __tmp__._1;
        };
        var _x57 = ((((_x56 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x44 : go.GoUInt64) : go.GoUInt64);
        var _x58:go.GoUInt64 = (0 : go.GoUInt64);
        var _x59:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x35, _x49, (0i64 : go.GoUInt64));
            _x58 = @:tmpset0 __tmp__._0;
            _x59 = @:tmpset0 __tmp__._1;
        };
        var _x60:go.GoUInt64 = (0 : go.GoUInt64);
        var _x61:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x37, _x51, ((_x59 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x60 = @:tmpset0 __tmp__._0;
            _x61 = @:tmpset0 __tmp__._1;
        };
        var _x62:go.GoUInt64 = (0 : go.GoUInt64);
        var _x63:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x39, _x53, ((_x61 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x62 = @:tmpset0 __tmp__._0;
            _x63 = @:tmpset0 __tmp__._1;
        };
        var _x64:go.GoUInt64 = (0 : go.GoUInt64);
        var _x65:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x41, _x55, ((_x63 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x64 = @:tmpset0 __tmp__._0;
            _x65 = @:tmpset0 __tmp__._1;
        };
        var _x66:go.GoUInt64 = (0 : go.GoUInt64);
        var _x67:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((_x42 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64), _x57, ((_x65 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x66 = @:tmpset0 __tmp__._0;
            _x67 = @:tmpset0 __tmp__._1;
        };
        var _x68:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x58, (-1i64 : go.GoUInt64));
            _x68 = @:tmpset0 __tmp__._1;
        };
        var _x70:go.GoUInt64 = (0 : go.GoUInt64);
        var _x71:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x68, (4294967295i64 : go.GoUInt64));
            _x71 = @:tmpset0 __tmp__._0;
            _x70 = @:tmpset0 __tmp__._1;
        };
        var _x72:go.GoUInt64 = (0 : go.GoUInt64);
        var _x73:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x68, (-1i64 : go.GoUInt64));
            _x73 = @:tmpset0 __tmp__._0;
            _x72 = @:tmpset0 __tmp__._1;
        };
        var _x74:go.GoUInt64 = (0 : go.GoUInt64);
        var _x75:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x68, (-4294967296i64 : go.GoUInt64));
            _x75 = @:tmpset0 __tmp__._0;
            _x74 = @:tmpset0 __tmp__._1;
        };
        var _x76:go.GoUInt64 = (0 : go.GoUInt64);
        var _x77:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x75, _x72, (0i64 : go.GoUInt64));
            _x76 = @:tmpset0 __tmp__._0;
            _x77 = @:tmpset0 __tmp__._1;
        };
        var _x78:go.GoUInt64 = (0 : go.GoUInt64);
        var _x79:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x73, _x70, ((_x77 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x78 = @:tmpset0 __tmp__._0;
            _x79 = @:tmpset0 __tmp__._1;
        };
        var _x80 = ((((_x79 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x71 : go.GoUInt64) : go.GoUInt64);
        var _x82:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x58, _x68, (0i64 : go.GoUInt64));
            _x82 = @:tmpset0 __tmp__._1;
        };
        var _x83:go.GoUInt64 = (0 : go.GoUInt64);
        var _x84:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x60, _x74, ((_x82 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x83 = @:tmpset0 __tmp__._0;
            _x84 = @:tmpset0 __tmp__._1;
        };
        var _x85:go.GoUInt64 = (0 : go.GoUInt64);
        var _x86:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x62, _x76, ((_x84 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x85 = @:tmpset0 __tmp__._0;
            _x86 = @:tmpset0 __tmp__._1;
        };
        var _x87:go.GoUInt64 = (0 : go.GoUInt64);
        var _x88:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x64, _x78, ((_x86 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x87 = @:tmpset0 __tmp__._0;
            _x88 = @:tmpset0 __tmp__._1;
        };
        var _x89:go.GoUInt64 = (0 : go.GoUInt64);
        var _x90:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x66, _x80, ((_x88 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x89 = @:tmpset0 __tmp__._0;
            _x90 = @:tmpset0 __tmp__._1;
        };
        var _x91 = ((((_x90 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + ((_x67 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x92:go.GoUInt64 = (0 : go.GoUInt64);
        var _x93:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(3 : go.GoInt)]);
            _x93 = @:tmpset0 __tmp__._0;
            _x92 = @:tmpset0 __tmp__._1;
        };
        var _x94:go.GoUInt64 = (0 : go.GoUInt64);
        var _x95:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(2 : go.GoInt)]);
            _x95 = @:tmpset0 __tmp__._0;
            _x94 = @:tmpset0 __tmp__._1;
        };
        var _x96:go.GoUInt64 = (0 : go.GoUInt64);
        var _x97:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(1 : go.GoInt)]);
            _x97 = @:tmpset0 __tmp__._0;
            _x96 = @:tmpset0 __tmp__._1;
        };
        var _x98:go.GoUInt64 = (0 : go.GoUInt64);
        var _x99:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(0 : go.GoInt)]);
            _x99 = @:tmpset0 __tmp__._0;
            _x98 = @:tmpset0 __tmp__._1;
        };
        var _x100:go.GoUInt64 = (0 : go.GoUInt64);
        var _x101:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x99, _x96, (0i64 : go.GoUInt64));
            _x100 = @:tmpset0 __tmp__._0;
            _x101 = @:tmpset0 __tmp__._1;
        };
        var _x102:go.GoUInt64 = (0 : go.GoUInt64);
        var _x103:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x97, _x94, ((_x101 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x102 = @:tmpset0 __tmp__._0;
            _x103 = @:tmpset0 __tmp__._1;
        };
        var _x104:go.GoUInt64 = (0 : go.GoUInt64);
        var _x105:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x95, _x92, ((_x103 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x104 = @:tmpset0 __tmp__._0;
            _x105 = @:tmpset0 __tmp__._1;
        };
        var _x106 = ((((_x105 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x93 : go.GoUInt64) : go.GoUInt64);
        var _x107:go.GoUInt64 = (0 : go.GoUInt64);
        var _x108:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x83, _x98, (0i64 : go.GoUInt64));
            _x107 = @:tmpset0 __tmp__._0;
            _x108 = @:tmpset0 __tmp__._1;
        };
        var _x109:go.GoUInt64 = (0 : go.GoUInt64);
        var _x110:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x85, _x100, ((_x108 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x109 = @:tmpset0 __tmp__._0;
            _x110 = @:tmpset0 __tmp__._1;
        };
        var _x111:go.GoUInt64 = (0 : go.GoUInt64);
        var _x112:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x87, _x102, ((_x110 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x111 = @:tmpset0 __tmp__._0;
            _x112 = @:tmpset0 __tmp__._1;
        };
        var _x113:go.GoUInt64 = (0 : go.GoUInt64);
        var _x114:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x89, _x104, ((_x112 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x113 = @:tmpset0 __tmp__._0;
            _x114 = @:tmpset0 __tmp__._1;
        };
        var _x115:go.GoUInt64 = (0 : go.GoUInt64);
        var _x116:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x91, _x106, ((_x114 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x115 = @:tmpset0 __tmp__._0;
            _x116 = @:tmpset0 __tmp__._1;
        };
        var _x117:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x107, (-1i64 : go.GoUInt64));
            _x117 = @:tmpset0 __tmp__._1;
        };
        var _x119:go.GoUInt64 = (0 : go.GoUInt64);
        var _x120:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x117, (4294967295i64 : go.GoUInt64));
            _x120 = @:tmpset0 __tmp__._0;
            _x119 = @:tmpset0 __tmp__._1;
        };
        var _x121:go.GoUInt64 = (0 : go.GoUInt64);
        var _x122:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x117, (-1i64 : go.GoUInt64));
            _x122 = @:tmpset0 __tmp__._0;
            _x121 = @:tmpset0 __tmp__._1;
        };
        var _x123:go.GoUInt64 = (0 : go.GoUInt64);
        var _x124:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x117, (-4294967296i64 : go.GoUInt64));
            _x124 = @:tmpset0 __tmp__._0;
            _x123 = @:tmpset0 __tmp__._1;
        };
        var _x125:go.GoUInt64 = (0 : go.GoUInt64);
        var _x126:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x124, _x121, (0i64 : go.GoUInt64));
            _x125 = @:tmpset0 __tmp__._0;
            _x126 = @:tmpset0 __tmp__._1;
        };
        var _x127:go.GoUInt64 = (0 : go.GoUInt64);
        var _x128:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x122, _x119, ((_x126 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x127 = @:tmpset0 __tmp__._0;
            _x128 = @:tmpset0 __tmp__._1;
        };
        var _x129 = ((((_x128 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x120 : go.GoUInt64) : go.GoUInt64);
        var _x131:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x107, _x117, (0i64 : go.GoUInt64));
            _x131 = @:tmpset0 __tmp__._1;
        };
        var _x132:go.GoUInt64 = (0 : go.GoUInt64);
        var _x133:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x109, _x123, ((_x131 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x132 = @:tmpset0 __tmp__._0;
            _x133 = @:tmpset0 __tmp__._1;
        };
        var _x134:go.GoUInt64 = (0 : go.GoUInt64);
        var _x135:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x111, _x125, ((_x133 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x134 = @:tmpset0 __tmp__._0;
            _x135 = @:tmpset0 __tmp__._1;
        };
        var _x136:go.GoUInt64 = (0 : go.GoUInt64);
        var _x137:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x113, _x127, ((_x135 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x136 = @:tmpset0 __tmp__._0;
            _x137 = @:tmpset0 __tmp__._1;
        };
        var _x138:go.GoUInt64 = (0 : go.GoUInt64);
        var _x139:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x115, _x129, ((_x137 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x138 = @:tmpset0 __tmp__._0;
            _x139 = @:tmpset0 __tmp__._1;
        };
        var _x140 = ((((_x139 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + ((_x116 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x141:go.GoUInt64 = (0 : go.GoUInt64);
        var _x142:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(3 : go.GoInt)]);
            _x142 = @:tmpset0 __tmp__._0;
            _x141 = @:tmpset0 __tmp__._1;
        };
        var _x143:go.GoUInt64 = (0 : go.GoUInt64);
        var _x144:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(2 : go.GoInt)]);
            _x144 = @:tmpset0 __tmp__._0;
            _x143 = @:tmpset0 __tmp__._1;
        };
        var _x145:go.GoUInt64 = (0 : go.GoUInt64);
        var _x146:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(1 : go.GoInt)]);
            _x146 = @:tmpset0 __tmp__._0;
            _x145 = @:tmpset0 __tmp__._1;
        };
        var _x147:go.GoUInt64 = (0 : go.GoUInt64);
        var _x148:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(0 : go.GoInt)]);
            _x148 = @:tmpset0 __tmp__._0;
            _x147 = @:tmpset0 __tmp__._1;
        };
        var _x149:go.GoUInt64 = (0 : go.GoUInt64);
        var _x150:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x148, _x145, (0i64 : go.GoUInt64));
            _x149 = @:tmpset0 __tmp__._0;
            _x150 = @:tmpset0 __tmp__._1;
        };
        var _x151:go.GoUInt64 = (0 : go.GoUInt64);
        var _x152:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x146, _x143, ((_x150 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x151 = @:tmpset0 __tmp__._0;
            _x152 = @:tmpset0 __tmp__._1;
        };
        var _x153:go.GoUInt64 = (0 : go.GoUInt64);
        var _x154:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x144, _x141, ((_x152 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x153 = @:tmpset0 __tmp__._0;
            _x154 = @:tmpset0 __tmp__._1;
        };
        var _x155 = ((((_x154 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x142 : go.GoUInt64) : go.GoUInt64);
        var _x156:go.GoUInt64 = (0 : go.GoUInt64);
        var _x157:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x132, _x147, (0i64 : go.GoUInt64));
            _x156 = @:tmpset0 __tmp__._0;
            _x157 = @:tmpset0 __tmp__._1;
        };
        var _x158:go.GoUInt64 = (0 : go.GoUInt64);
        var _x159:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x134, _x149, ((_x157 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x158 = @:tmpset0 __tmp__._0;
            _x159 = @:tmpset0 __tmp__._1;
        };
        var _x160:go.GoUInt64 = (0 : go.GoUInt64);
        var _x161:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x136, _x151, ((_x159 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x160 = @:tmpset0 __tmp__._0;
            _x161 = @:tmpset0 __tmp__._1;
        };
        var _x162:go.GoUInt64 = (0 : go.GoUInt64);
        var _x163:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x138, _x153, ((_x161 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x162 = @:tmpset0 __tmp__._0;
            _x163 = @:tmpset0 __tmp__._1;
        };
        var _x164:go.GoUInt64 = (0 : go.GoUInt64);
        var _x165:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x140, _x155, ((_x163 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x164 = @:tmpset0 __tmp__._0;
            _x165 = @:tmpset0 __tmp__._1;
        };
        var _x166:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x156, (-1i64 : go.GoUInt64));
            _x166 = @:tmpset0 __tmp__._1;
        };
        var _x168:go.GoUInt64 = (0 : go.GoUInt64);
        var _x169:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x166, (4294967295i64 : go.GoUInt64));
            _x169 = @:tmpset0 __tmp__._0;
            _x168 = @:tmpset0 __tmp__._1;
        };
        var _x170:go.GoUInt64 = (0 : go.GoUInt64);
        var _x171:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x166, (-1i64 : go.GoUInt64));
            _x171 = @:tmpset0 __tmp__._0;
            _x170 = @:tmpset0 __tmp__._1;
        };
        var _x172:go.GoUInt64 = (0 : go.GoUInt64);
        var _x173:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x166, (-4294967296i64 : go.GoUInt64));
            _x173 = @:tmpset0 __tmp__._0;
            _x172 = @:tmpset0 __tmp__._1;
        };
        var _x174:go.GoUInt64 = (0 : go.GoUInt64);
        var _x175:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x173, _x170, (0i64 : go.GoUInt64));
            _x174 = @:tmpset0 __tmp__._0;
            _x175 = @:tmpset0 __tmp__._1;
        };
        var _x176:go.GoUInt64 = (0 : go.GoUInt64);
        var _x177:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x171, _x168, ((_x175 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x176 = @:tmpset0 __tmp__._0;
            _x177 = @:tmpset0 __tmp__._1;
        };
        var _x178 = ((((_x177 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x169 : go.GoUInt64) : go.GoUInt64);
        var _x180:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x156, _x166, (0i64 : go.GoUInt64));
            _x180 = @:tmpset0 __tmp__._1;
        };
        var _x181:go.GoUInt64 = (0 : go.GoUInt64);
        var _x182:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x158, _x172, ((_x180 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x181 = @:tmpset0 __tmp__._0;
            _x182 = @:tmpset0 __tmp__._1;
        };
        var _x183:go.GoUInt64 = (0 : go.GoUInt64);
        var _x184:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x160, _x174, ((_x182 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x183 = @:tmpset0 __tmp__._0;
            _x184 = @:tmpset0 __tmp__._1;
        };
        var _x185:go.GoUInt64 = (0 : go.GoUInt64);
        var _x186:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x162, _x176, ((_x184 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x185 = @:tmpset0 __tmp__._0;
            _x186 = @:tmpset0 __tmp__._1;
        };
        var _x187:go.GoUInt64 = (0 : go.GoUInt64);
        var _x188:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x164, _x178, ((_x186 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x187 = @:tmpset0 __tmp__._0;
            _x188 = @:tmpset0 __tmp__._1;
        };
        var _x189 = ((((_x188 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + ((_x165 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x190:go.GoUInt64 = (0 : go.GoUInt64);
        var _x191:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x181, (1i64 : go.GoUInt64), (0i64 : go.GoUInt64));
            _x190 = @:tmpset0 __tmp__._0;
            _x191 = @:tmpset0 __tmp__._1;
        };
        var _x192:go.GoUInt64 = (0 : go.GoUInt64);
        var _x193:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x183, (-4294967296i64 : go.GoUInt64), ((_x191 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x192 = @:tmpset0 __tmp__._0;
            _x193 = @:tmpset0 __tmp__._1;
        };
        var _x194:go.GoUInt64 = (0 : go.GoUInt64);
        var _x195:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x185, (-1i64 : go.GoUInt64), ((_x193 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x194 = @:tmpset0 __tmp__._0;
            _x195 = @:tmpset0 __tmp__._1;
        };
        var _x196:go.GoUInt64 = (0 : go.GoUInt64);
        var _x197:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x187, (4294967295i64 : go.GoUInt64), ((_x195 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x196 = @:tmpset0 __tmp__._0;
            _x197 = @:tmpset0 __tmp__._1;
        };
        var _x199:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x189, (0i64 : go.GoUInt64), ((_x197 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x199 = @:tmpset0 __tmp__._1;
        };
        var _x200:go.GoUInt64 = (0 : go.GoUInt64), _x200__pointer__ = go.Go.pointer(_x200);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_fiat64.go#L372"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224cmovznzu64._p224CmovznzU64(_x200__pointer__, (_x199 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1), _x190, _x181);
        var _x201:go.GoUInt64 = (0 : go.GoUInt64), _x201__pointer__ = go.Go.pointer(_x201);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_fiat64.go#L374"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224cmovznzu64._p224CmovznzU64(_x201__pointer__, (_x199 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1), _x192, _x183);
        var _x202:go.GoUInt64 = (0 : go.GoUInt64), _x202__pointer__ = go.Go.pointer(_x202);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_fiat64.go#L376"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224cmovznzu64._p224CmovznzU64(_x202__pointer__, (_x199 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1), _x194, _x185);
        var _x203:go.GoUInt64 = (0 : go.GoUInt64), _x203__pointer__ = go.Go.pointer(_x203);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_fiat64.go#L378"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224cmovznzu64._p224CmovznzU64(_x203__pointer__, (_x199 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1), _x196, _x187);
        _out1[(0 : go.GoInt)] = _x200;
        _out1[(1 : go.GoInt)] = _x201;
        _out1[(2 : go.GoInt)] = _x202;
        _out1[(3 : go.GoInt)] = _x203;
    }
