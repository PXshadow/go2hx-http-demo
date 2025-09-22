package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p521Mul(_out1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>, _arg1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>, _arg2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>):Void {
        var _x1 = (_arg1[(1 : go.GoInt)] : go.GoUInt64);
        var _x2 = (_arg1[(2 : go.GoInt)] : go.GoUInt64);
        var _x3 = (_arg1[(3 : go.GoInt)] : go.GoUInt64);
        var _x4 = (_arg1[(4 : go.GoInt)] : go.GoUInt64);
        var _x5 = (_arg1[(5 : go.GoInt)] : go.GoUInt64);
        var _x6 = (_arg1[(6 : go.GoInt)] : go.GoUInt64);
        var _x7 = (_arg1[(7 : go.GoInt)] : go.GoUInt64);
        var _x8 = (_arg1[(8 : go.GoInt)] : go.GoUInt64);
        var _x9 = (_arg1[(0 : go.GoInt)] : go.GoUInt64);
        var _x10:go.GoUInt64 = (0 : go.GoUInt64);
        var _x11:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x9, _arg2[(8 : go.GoInt)]);
            _x11 = @:tmpset0 __tmp__._0;
            _x10 = @:tmpset0 __tmp__._1;
        };
        var _x12:go.GoUInt64 = (0 : go.GoUInt64);
        var _x13:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x9, _arg2[(7 : go.GoInt)]);
            _x13 = @:tmpset0 __tmp__._0;
            _x12 = @:tmpset0 __tmp__._1;
        };
        var _x14:go.GoUInt64 = (0 : go.GoUInt64);
        var _x15:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x9, _arg2[(6 : go.GoInt)]);
            _x15 = @:tmpset0 __tmp__._0;
            _x14 = @:tmpset0 __tmp__._1;
        };
        var _x16:go.GoUInt64 = (0 : go.GoUInt64);
        var _x17:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x9, _arg2[(5 : go.GoInt)]);
            _x17 = @:tmpset0 __tmp__._0;
            _x16 = @:tmpset0 __tmp__._1;
        };
        var _x18:go.GoUInt64 = (0 : go.GoUInt64);
        var _x19:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x9, _arg2[(4 : go.GoInt)]);
            _x19 = @:tmpset0 __tmp__._0;
            _x18 = @:tmpset0 __tmp__._1;
        };
        var _x20:go.GoUInt64 = (0 : go.GoUInt64);
        var _x21:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x9, _arg2[(3 : go.GoInt)]);
            _x21 = @:tmpset0 __tmp__._0;
            _x20 = @:tmpset0 __tmp__._1;
        };
        var _x22:go.GoUInt64 = (0 : go.GoUInt64);
        var _x23:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x9, _arg2[(2 : go.GoInt)]);
            _x23 = @:tmpset0 __tmp__._0;
            _x22 = @:tmpset0 __tmp__._1;
        };
        var _x24:go.GoUInt64 = (0 : go.GoUInt64);
        var _x25:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x9, _arg2[(1 : go.GoInt)]);
            _x25 = @:tmpset0 __tmp__._0;
            _x24 = @:tmpset0 __tmp__._1;
        };
        var _x26:go.GoUInt64 = (0 : go.GoUInt64);
        var _x27:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x9, _arg2[(0 : go.GoInt)]);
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
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x25, _x22, ((_x29 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x30 = @:tmpset0 __tmp__._0;
            _x31 = @:tmpset0 __tmp__._1;
        };
        var _x32:go.GoUInt64 = (0 : go.GoUInt64);
        var _x33:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x23, _x20, ((_x31 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x32 = @:tmpset0 __tmp__._0;
            _x33 = @:tmpset0 __tmp__._1;
        };
        var _x34:go.GoUInt64 = (0 : go.GoUInt64);
        var _x35:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x21, _x18, ((_x33 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x34 = @:tmpset0 __tmp__._0;
            _x35 = @:tmpset0 __tmp__._1;
        };
        var _x36:go.GoUInt64 = (0 : go.GoUInt64);
        var _x37:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x19, _x16, ((_x35 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x36 = @:tmpset0 __tmp__._0;
            _x37 = @:tmpset0 __tmp__._1;
        };
        var _x38:go.GoUInt64 = (0 : go.GoUInt64);
        var _x39:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x17, _x14, ((_x37 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x38 = @:tmpset0 __tmp__._0;
            _x39 = @:tmpset0 __tmp__._1;
        };
        var _x40:go.GoUInt64 = (0 : go.GoUInt64);
        var _x41:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x15, _x12, ((_x39 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x40 = @:tmpset0 __tmp__._0;
            _x41 = @:tmpset0 __tmp__._1;
        };
        var _x42:go.GoUInt64 = (0 : go.GoUInt64);
        var _x43:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x13, _x10, ((_x41 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x42 = @:tmpset0 __tmp__._0;
            _x43 = @:tmpset0 __tmp__._1;
        };
        var _x44 = ((((_x43 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x11 : go.GoUInt64) : go.GoUInt64);
        var _x45:go.GoUInt64 = (0 : go.GoUInt64);
        var _x46:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x26, (511i64 : go.GoUInt64));
            _x46 = @:tmpset0 __tmp__._0;
            _x45 = @:tmpset0 __tmp__._1;
        };
        var _x47:go.GoUInt64 = (0 : go.GoUInt64);
        var _x48:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x26, (-1i64 : go.GoUInt64));
            _x48 = @:tmpset0 __tmp__._0;
            _x47 = @:tmpset0 __tmp__._1;
        };
        var _x49:go.GoUInt64 = (0 : go.GoUInt64);
        var _x50:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x26, (-1i64 : go.GoUInt64));
            _x50 = @:tmpset0 __tmp__._0;
            _x49 = @:tmpset0 __tmp__._1;
        };
        var _x51:go.GoUInt64 = (0 : go.GoUInt64);
        var _x52:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x26, (-1i64 : go.GoUInt64));
            _x52 = @:tmpset0 __tmp__._0;
            _x51 = @:tmpset0 __tmp__._1;
        };
        var _x53:go.GoUInt64 = (0 : go.GoUInt64);
        var _x54:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x26, (-1i64 : go.GoUInt64));
            _x54 = @:tmpset0 __tmp__._0;
            _x53 = @:tmpset0 __tmp__._1;
        };
        var _x55:go.GoUInt64 = (0 : go.GoUInt64);
        var _x56:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x26, (-1i64 : go.GoUInt64));
            _x56 = @:tmpset0 __tmp__._0;
            _x55 = @:tmpset0 __tmp__._1;
        };
        var _x57:go.GoUInt64 = (0 : go.GoUInt64);
        var _x58:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x26, (-1i64 : go.GoUInt64));
            _x58 = @:tmpset0 __tmp__._0;
            _x57 = @:tmpset0 __tmp__._1;
        };
        var _x59:go.GoUInt64 = (0 : go.GoUInt64);
        var _x60:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x26, (-1i64 : go.GoUInt64));
            _x60 = @:tmpset0 __tmp__._0;
            _x59 = @:tmpset0 __tmp__._1;
        };
        var _x61:go.GoUInt64 = (0 : go.GoUInt64);
        var _x62:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x26, (-1i64 : go.GoUInt64));
            _x62 = @:tmpset0 __tmp__._0;
            _x61 = @:tmpset0 __tmp__._1;
        };
        var _x63:go.GoUInt64 = (0 : go.GoUInt64);
        var _x64:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x62, _x59, (0i64 : go.GoUInt64));
            _x63 = @:tmpset0 __tmp__._0;
            _x64 = @:tmpset0 __tmp__._1;
        };
        var _x65:go.GoUInt64 = (0 : go.GoUInt64);
        var _x66:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x60, _x57, ((_x64 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x65 = @:tmpset0 __tmp__._0;
            _x66 = @:tmpset0 __tmp__._1;
        };
        var _x67:go.GoUInt64 = (0 : go.GoUInt64);
        var _x68:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x58, _x55, ((_x66 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x67 = @:tmpset0 __tmp__._0;
            _x68 = @:tmpset0 __tmp__._1;
        };
        var _x69:go.GoUInt64 = (0 : go.GoUInt64);
        var _x70:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x56, _x53, ((_x68 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x69 = @:tmpset0 __tmp__._0;
            _x70 = @:tmpset0 __tmp__._1;
        };
        var _x71:go.GoUInt64 = (0 : go.GoUInt64);
        var _x72:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x54, _x51, ((_x70 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x71 = @:tmpset0 __tmp__._0;
            _x72 = @:tmpset0 __tmp__._1;
        };
        var _x73:go.GoUInt64 = (0 : go.GoUInt64);
        var _x74:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x52, _x49, ((_x72 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x73 = @:tmpset0 __tmp__._0;
            _x74 = @:tmpset0 __tmp__._1;
        };
        var _x75:go.GoUInt64 = (0 : go.GoUInt64);
        var _x76:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x50, _x47, ((_x74 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x75 = @:tmpset0 __tmp__._0;
            _x76 = @:tmpset0 __tmp__._1;
        };
        var _x77:go.GoUInt64 = (0 : go.GoUInt64);
        var _x78:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x48, _x45, ((_x76 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x77 = @:tmpset0 __tmp__._0;
            _x78 = @:tmpset0 __tmp__._1;
        };
        var _x79 = ((((_x78 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x46 : go.GoUInt64) : go.GoUInt64);
        var _x81:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x26, _x61, (0i64 : go.GoUInt64));
            _x81 = @:tmpset0 __tmp__._1;
        };
        var _x82:go.GoUInt64 = (0 : go.GoUInt64);
        var _x83:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x28, _x63, ((_x81 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x82 = @:tmpset0 __tmp__._0;
            _x83 = @:tmpset0 __tmp__._1;
        };
        var _x84:go.GoUInt64 = (0 : go.GoUInt64);
        var _x85:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x30, _x65, ((_x83 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x84 = @:tmpset0 __tmp__._0;
            _x85 = @:tmpset0 __tmp__._1;
        };
        var _x86:go.GoUInt64 = (0 : go.GoUInt64);
        var _x87:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x32, _x67, ((_x85 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x86 = @:tmpset0 __tmp__._0;
            _x87 = @:tmpset0 __tmp__._1;
        };
        var _x88:go.GoUInt64 = (0 : go.GoUInt64);
        var _x89:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x34, _x69, ((_x87 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x88 = @:tmpset0 __tmp__._0;
            _x89 = @:tmpset0 __tmp__._1;
        };
        var _x90:go.GoUInt64 = (0 : go.GoUInt64);
        var _x91:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x36, _x71, ((_x89 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x90 = @:tmpset0 __tmp__._0;
            _x91 = @:tmpset0 __tmp__._1;
        };
        var _x92:go.GoUInt64 = (0 : go.GoUInt64);
        var _x93:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x38, _x73, ((_x91 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x92 = @:tmpset0 __tmp__._0;
            _x93 = @:tmpset0 __tmp__._1;
        };
        var _x94:go.GoUInt64 = (0 : go.GoUInt64);
        var _x95:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x40, _x75, ((_x93 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x94 = @:tmpset0 __tmp__._0;
            _x95 = @:tmpset0 __tmp__._1;
        };
        var _x96:go.GoUInt64 = (0 : go.GoUInt64);
        var _x97:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x42, _x77, ((_x95 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x96 = @:tmpset0 __tmp__._0;
            _x97 = @:tmpset0 __tmp__._1;
        };
        var _x98:go.GoUInt64 = (0 : go.GoUInt64);
        var _x99:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x44, _x79, ((_x97 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x98 = @:tmpset0 __tmp__._0;
            _x99 = @:tmpset0 __tmp__._1;
        };
        var _x100:go.GoUInt64 = (0 : go.GoUInt64);
        var _x101:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(8 : go.GoInt)]);
            _x101 = @:tmpset0 __tmp__._0;
            _x100 = @:tmpset0 __tmp__._1;
        };
        var _x102:go.GoUInt64 = (0 : go.GoUInt64);
        var _x103:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(7 : go.GoInt)]);
            _x103 = @:tmpset0 __tmp__._0;
            _x102 = @:tmpset0 __tmp__._1;
        };
        var _x104:go.GoUInt64 = (0 : go.GoUInt64);
        var _x105:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(6 : go.GoInt)]);
            _x105 = @:tmpset0 __tmp__._0;
            _x104 = @:tmpset0 __tmp__._1;
        };
        var _x106:go.GoUInt64 = (0 : go.GoUInt64);
        var _x107:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(5 : go.GoInt)]);
            _x107 = @:tmpset0 __tmp__._0;
            _x106 = @:tmpset0 __tmp__._1;
        };
        var _x108:go.GoUInt64 = (0 : go.GoUInt64);
        var _x109:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(4 : go.GoInt)]);
            _x109 = @:tmpset0 __tmp__._0;
            _x108 = @:tmpset0 __tmp__._1;
        };
        var _x110:go.GoUInt64 = (0 : go.GoUInt64);
        var _x111:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(3 : go.GoInt)]);
            _x111 = @:tmpset0 __tmp__._0;
            _x110 = @:tmpset0 __tmp__._1;
        };
        var _x112:go.GoUInt64 = (0 : go.GoUInt64);
        var _x113:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(2 : go.GoInt)]);
            _x113 = @:tmpset0 __tmp__._0;
            _x112 = @:tmpset0 __tmp__._1;
        };
        var _x114:go.GoUInt64 = (0 : go.GoUInt64);
        var _x115:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(1 : go.GoInt)]);
            _x115 = @:tmpset0 __tmp__._0;
            _x114 = @:tmpset0 __tmp__._1;
        };
        var _x116:go.GoUInt64 = (0 : go.GoUInt64);
        var _x117:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(0 : go.GoInt)]);
            _x117 = @:tmpset0 __tmp__._0;
            _x116 = @:tmpset0 __tmp__._1;
        };
        var _x118:go.GoUInt64 = (0 : go.GoUInt64);
        var _x119:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x117, _x114, (0i64 : go.GoUInt64));
            _x118 = @:tmpset0 __tmp__._0;
            _x119 = @:tmpset0 __tmp__._1;
        };
        var _x120:go.GoUInt64 = (0 : go.GoUInt64);
        var _x121:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x115, _x112, ((_x119 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x120 = @:tmpset0 __tmp__._0;
            _x121 = @:tmpset0 __tmp__._1;
        };
        var _x122:go.GoUInt64 = (0 : go.GoUInt64);
        var _x123:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x113, _x110, ((_x121 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x122 = @:tmpset0 __tmp__._0;
            _x123 = @:tmpset0 __tmp__._1;
        };
        var _x124:go.GoUInt64 = (0 : go.GoUInt64);
        var _x125:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x111, _x108, ((_x123 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x124 = @:tmpset0 __tmp__._0;
            _x125 = @:tmpset0 __tmp__._1;
        };
        var _x126:go.GoUInt64 = (0 : go.GoUInt64);
        var _x127:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x109, _x106, ((_x125 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x126 = @:tmpset0 __tmp__._0;
            _x127 = @:tmpset0 __tmp__._1;
        };
        var _x128:go.GoUInt64 = (0 : go.GoUInt64);
        var _x129:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x107, _x104, ((_x127 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x128 = @:tmpset0 __tmp__._0;
            _x129 = @:tmpset0 __tmp__._1;
        };
        var _x130:go.GoUInt64 = (0 : go.GoUInt64);
        var _x131:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x105, _x102, ((_x129 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x130 = @:tmpset0 __tmp__._0;
            _x131 = @:tmpset0 __tmp__._1;
        };
        var _x132:go.GoUInt64 = (0 : go.GoUInt64);
        var _x133:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x103, _x100, ((_x131 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x132 = @:tmpset0 __tmp__._0;
            _x133 = @:tmpset0 __tmp__._1;
        };
        var _x134 = ((((_x133 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x101 : go.GoUInt64) : go.GoUInt64);
        var _x135:go.GoUInt64 = (0 : go.GoUInt64);
        var _x136:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x82, _x116, (0i64 : go.GoUInt64));
            _x135 = @:tmpset0 __tmp__._0;
            _x136 = @:tmpset0 __tmp__._1;
        };
        var _x137:go.GoUInt64 = (0 : go.GoUInt64);
        var _x138:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x84, _x118, ((_x136 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x137 = @:tmpset0 __tmp__._0;
            _x138 = @:tmpset0 __tmp__._1;
        };
        var _x139:go.GoUInt64 = (0 : go.GoUInt64);
        var _x140:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x86, _x120, ((_x138 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x139 = @:tmpset0 __tmp__._0;
            _x140 = @:tmpset0 __tmp__._1;
        };
        var _x141:go.GoUInt64 = (0 : go.GoUInt64);
        var _x142:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x88, _x122, ((_x140 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x141 = @:tmpset0 __tmp__._0;
            _x142 = @:tmpset0 __tmp__._1;
        };
        var _x143:go.GoUInt64 = (0 : go.GoUInt64);
        var _x144:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x90, _x124, ((_x142 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x143 = @:tmpset0 __tmp__._0;
            _x144 = @:tmpset0 __tmp__._1;
        };
        var _x145:go.GoUInt64 = (0 : go.GoUInt64);
        var _x146:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x92, _x126, ((_x144 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x145 = @:tmpset0 __tmp__._0;
            _x146 = @:tmpset0 __tmp__._1;
        };
        var _x147:go.GoUInt64 = (0 : go.GoUInt64);
        var _x148:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x94, _x128, ((_x146 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x147 = @:tmpset0 __tmp__._0;
            _x148 = @:tmpset0 __tmp__._1;
        };
        var _x149:go.GoUInt64 = (0 : go.GoUInt64);
        var _x150:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x96, _x130, ((_x148 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x149 = @:tmpset0 __tmp__._0;
            _x150 = @:tmpset0 __tmp__._1;
        };
        var _x151:go.GoUInt64 = (0 : go.GoUInt64);
        var _x152:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x98, _x132, ((_x150 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x151 = @:tmpset0 __tmp__._0;
            _x152 = @:tmpset0 __tmp__._1;
        };
        var _x153:go.GoUInt64 = (0 : go.GoUInt64);
        var _x154:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((_x99 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64), _x134, ((_x152 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x153 = @:tmpset0 __tmp__._0;
            _x154 = @:tmpset0 __tmp__._1;
        };
        var _x155:go.GoUInt64 = (0 : go.GoUInt64);
        var _x156:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x135, (511i64 : go.GoUInt64));
            _x156 = @:tmpset0 __tmp__._0;
            _x155 = @:tmpset0 __tmp__._1;
        };
        var _x157:go.GoUInt64 = (0 : go.GoUInt64);
        var _x158:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x135, (-1i64 : go.GoUInt64));
            _x158 = @:tmpset0 __tmp__._0;
            _x157 = @:tmpset0 __tmp__._1;
        };
        var _x159:go.GoUInt64 = (0 : go.GoUInt64);
        var _x160:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x135, (-1i64 : go.GoUInt64));
            _x160 = @:tmpset0 __tmp__._0;
            _x159 = @:tmpset0 __tmp__._1;
        };
        var _x161:go.GoUInt64 = (0 : go.GoUInt64);
        var _x162:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x135, (-1i64 : go.GoUInt64));
            _x162 = @:tmpset0 __tmp__._0;
            _x161 = @:tmpset0 __tmp__._1;
        };
        var _x163:go.GoUInt64 = (0 : go.GoUInt64);
        var _x164:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x135, (-1i64 : go.GoUInt64));
            _x164 = @:tmpset0 __tmp__._0;
            _x163 = @:tmpset0 __tmp__._1;
        };
        var _x165:go.GoUInt64 = (0 : go.GoUInt64);
        var _x166:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x135, (-1i64 : go.GoUInt64));
            _x166 = @:tmpset0 __tmp__._0;
            _x165 = @:tmpset0 __tmp__._1;
        };
        var _x167:go.GoUInt64 = (0 : go.GoUInt64);
        var _x168:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x135, (-1i64 : go.GoUInt64));
            _x168 = @:tmpset0 __tmp__._0;
            _x167 = @:tmpset0 __tmp__._1;
        };
        var _x169:go.GoUInt64 = (0 : go.GoUInt64);
        var _x170:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x135, (-1i64 : go.GoUInt64));
            _x170 = @:tmpset0 __tmp__._0;
            _x169 = @:tmpset0 __tmp__._1;
        };
        var _x171:go.GoUInt64 = (0 : go.GoUInt64);
        var _x172:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x135, (-1i64 : go.GoUInt64));
            _x172 = @:tmpset0 __tmp__._0;
            _x171 = @:tmpset0 __tmp__._1;
        };
        var _x173:go.GoUInt64 = (0 : go.GoUInt64);
        var _x174:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x172, _x169, (0i64 : go.GoUInt64));
            _x173 = @:tmpset0 __tmp__._0;
            _x174 = @:tmpset0 __tmp__._1;
        };
        var _x175:go.GoUInt64 = (0 : go.GoUInt64);
        var _x176:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x170, _x167, ((_x174 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x175 = @:tmpset0 __tmp__._0;
            _x176 = @:tmpset0 __tmp__._1;
        };
        var _x177:go.GoUInt64 = (0 : go.GoUInt64);
        var _x178:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x168, _x165, ((_x176 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x177 = @:tmpset0 __tmp__._0;
            _x178 = @:tmpset0 __tmp__._1;
        };
        var _x179:go.GoUInt64 = (0 : go.GoUInt64);
        var _x180:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x166, _x163, ((_x178 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x179 = @:tmpset0 __tmp__._0;
            _x180 = @:tmpset0 __tmp__._1;
        };
        var _x181:go.GoUInt64 = (0 : go.GoUInt64);
        var _x182:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x164, _x161, ((_x180 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x181 = @:tmpset0 __tmp__._0;
            _x182 = @:tmpset0 __tmp__._1;
        };
        var _x183:go.GoUInt64 = (0 : go.GoUInt64);
        var _x184:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x162, _x159, ((_x182 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x183 = @:tmpset0 __tmp__._0;
            _x184 = @:tmpset0 __tmp__._1;
        };
        var _x185:go.GoUInt64 = (0 : go.GoUInt64);
        var _x186:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x160, _x157, ((_x184 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x185 = @:tmpset0 __tmp__._0;
            _x186 = @:tmpset0 __tmp__._1;
        };
        var _x187:go.GoUInt64 = (0 : go.GoUInt64);
        var _x188:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x158, _x155, ((_x186 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x187 = @:tmpset0 __tmp__._0;
            _x188 = @:tmpset0 __tmp__._1;
        };
        var _x189 = ((((_x188 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x156 : go.GoUInt64) : go.GoUInt64);
        var _x191:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x135, _x171, (0i64 : go.GoUInt64));
            _x191 = @:tmpset0 __tmp__._1;
        };
        var _x192:go.GoUInt64 = (0 : go.GoUInt64);
        var _x193:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x137, _x173, ((_x191 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x192 = @:tmpset0 __tmp__._0;
            _x193 = @:tmpset0 __tmp__._1;
        };
        var _x194:go.GoUInt64 = (0 : go.GoUInt64);
        var _x195:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x139, _x175, ((_x193 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x194 = @:tmpset0 __tmp__._0;
            _x195 = @:tmpset0 __tmp__._1;
        };
        var _x196:go.GoUInt64 = (0 : go.GoUInt64);
        var _x197:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x141, _x177, ((_x195 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x196 = @:tmpset0 __tmp__._0;
            _x197 = @:tmpset0 __tmp__._1;
        };
        var _x198:go.GoUInt64 = (0 : go.GoUInt64);
        var _x199:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x143, _x179, ((_x197 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x198 = @:tmpset0 __tmp__._0;
            _x199 = @:tmpset0 __tmp__._1;
        };
        var _x200:go.GoUInt64 = (0 : go.GoUInt64);
        var _x201:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x145, _x181, ((_x199 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x200 = @:tmpset0 __tmp__._0;
            _x201 = @:tmpset0 __tmp__._1;
        };
        var _x202:go.GoUInt64 = (0 : go.GoUInt64);
        var _x203:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x147, _x183, ((_x201 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x202 = @:tmpset0 __tmp__._0;
            _x203 = @:tmpset0 __tmp__._1;
        };
        var _x204:go.GoUInt64 = (0 : go.GoUInt64);
        var _x205:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x149, _x185, ((_x203 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x204 = @:tmpset0 __tmp__._0;
            _x205 = @:tmpset0 __tmp__._1;
        };
        var _x206:go.GoUInt64 = (0 : go.GoUInt64);
        var _x207:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x151, _x187, ((_x205 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x206 = @:tmpset0 __tmp__._0;
            _x207 = @:tmpset0 __tmp__._1;
        };
        var _x208:go.GoUInt64 = (0 : go.GoUInt64);
        var _x209:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x153, _x189, ((_x207 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x208 = @:tmpset0 __tmp__._0;
            _x209 = @:tmpset0 __tmp__._1;
        };
        var _x210 = ((((_x209 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((_x154 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x211:go.GoUInt64 = (0 : go.GoUInt64);
        var _x212:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(8 : go.GoInt)]);
            _x212 = @:tmpset0 __tmp__._0;
            _x211 = @:tmpset0 __tmp__._1;
        };
        var _x213:go.GoUInt64 = (0 : go.GoUInt64);
        var _x214:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(7 : go.GoInt)]);
            _x214 = @:tmpset0 __tmp__._0;
            _x213 = @:tmpset0 __tmp__._1;
        };
        var _x215:go.GoUInt64 = (0 : go.GoUInt64);
        var _x216:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(6 : go.GoInt)]);
            _x216 = @:tmpset0 __tmp__._0;
            _x215 = @:tmpset0 __tmp__._1;
        };
        var _x217:go.GoUInt64 = (0 : go.GoUInt64);
        var _x218:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(5 : go.GoInt)]);
            _x218 = @:tmpset0 __tmp__._0;
            _x217 = @:tmpset0 __tmp__._1;
        };
        var _x219:go.GoUInt64 = (0 : go.GoUInt64);
        var _x220:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(4 : go.GoInt)]);
            _x220 = @:tmpset0 __tmp__._0;
            _x219 = @:tmpset0 __tmp__._1;
        };
        var _x221:go.GoUInt64 = (0 : go.GoUInt64);
        var _x222:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(3 : go.GoInt)]);
            _x222 = @:tmpset0 __tmp__._0;
            _x221 = @:tmpset0 __tmp__._1;
        };
        var _x223:go.GoUInt64 = (0 : go.GoUInt64);
        var _x224:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(2 : go.GoInt)]);
            _x224 = @:tmpset0 __tmp__._0;
            _x223 = @:tmpset0 __tmp__._1;
        };
        var _x225:go.GoUInt64 = (0 : go.GoUInt64);
        var _x226:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(1 : go.GoInt)]);
            _x226 = @:tmpset0 __tmp__._0;
            _x225 = @:tmpset0 __tmp__._1;
        };
        var _x227:go.GoUInt64 = (0 : go.GoUInt64);
        var _x228:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(0 : go.GoInt)]);
            _x228 = @:tmpset0 __tmp__._0;
            _x227 = @:tmpset0 __tmp__._1;
        };
        var _x229:go.GoUInt64 = (0 : go.GoUInt64);
        var _x230:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x228, _x225, (0i64 : go.GoUInt64));
            _x229 = @:tmpset0 __tmp__._0;
            _x230 = @:tmpset0 __tmp__._1;
        };
        var _x231:go.GoUInt64 = (0 : go.GoUInt64);
        var _x232:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x226, _x223, ((_x230 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x231 = @:tmpset0 __tmp__._0;
            _x232 = @:tmpset0 __tmp__._1;
        };
        var _x233:go.GoUInt64 = (0 : go.GoUInt64);
        var _x234:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x224, _x221, ((_x232 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x233 = @:tmpset0 __tmp__._0;
            _x234 = @:tmpset0 __tmp__._1;
        };
        var _x235:go.GoUInt64 = (0 : go.GoUInt64);
        var _x236:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x222, _x219, ((_x234 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x235 = @:tmpset0 __tmp__._0;
            _x236 = @:tmpset0 __tmp__._1;
        };
        var _x237:go.GoUInt64 = (0 : go.GoUInt64);
        var _x238:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x220, _x217, ((_x236 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x237 = @:tmpset0 __tmp__._0;
            _x238 = @:tmpset0 __tmp__._1;
        };
        var _x239:go.GoUInt64 = (0 : go.GoUInt64);
        var _x240:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x218, _x215, ((_x238 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x239 = @:tmpset0 __tmp__._0;
            _x240 = @:tmpset0 __tmp__._1;
        };
        var _x241:go.GoUInt64 = (0 : go.GoUInt64);
        var _x242:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x216, _x213, ((_x240 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x241 = @:tmpset0 __tmp__._0;
            _x242 = @:tmpset0 __tmp__._1;
        };
        var _x243:go.GoUInt64 = (0 : go.GoUInt64);
        var _x244:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x214, _x211, ((_x242 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x243 = @:tmpset0 __tmp__._0;
            _x244 = @:tmpset0 __tmp__._1;
        };
        var _x245 = ((((_x244 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x212 : go.GoUInt64) : go.GoUInt64);
        var _x246:go.GoUInt64 = (0 : go.GoUInt64);
        var _x247:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x192, _x227, (0i64 : go.GoUInt64));
            _x246 = @:tmpset0 __tmp__._0;
            _x247 = @:tmpset0 __tmp__._1;
        };
        var _x248:go.GoUInt64 = (0 : go.GoUInt64);
        var _x249:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x194, _x229, ((_x247 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x248 = @:tmpset0 __tmp__._0;
            _x249 = @:tmpset0 __tmp__._1;
        };
        var _x250:go.GoUInt64 = (0 : go.GoUInt64);
        var _x251:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x196, _x231, ((_x249 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x250 = @:tmpset0 __tmp__._0;
            _x251 = @:tmpset0 __tmp__._1;
        };
        var _x252:go.GoUInt64 = (0 : go.GoUInt64);
        var _x253:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x198, _x233, ((_x251 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x252 = @:tmpset0 __tmp__._0;
            _x253 = @:tmpset0 __tmp__._1;
        };
        var _x254:go.GoUInt64 = (0 : go.GoUInt64);
        var _x255:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x200, _x235, ((_x253 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x254 = @:tmpset0 __tmp__._0;
            _x255 = @:tmpset0 __tmp__._1;
        };
        var _x256:go.GoUInt64 = (0 : go.GoUInt64);
        var _x257:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x202, _x237, ((_x255 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x256 = @:tmpset0 __tmp__._0;
            _x257 = @:tmpset0 __tmp__._1;
        };
        var _x258:go.GoUInt64 = (0 : go.GoUInt64);
        var _x259:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x204, _x239, ((_x257 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x258 = @:tmpset0 __tmp__._0;
            _x259 = @:tmpset0 __tmp__._1;
        };
        var _x260:go.GoUInt64 = (0 : go.GoUInt64);
        var _x261:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x206, _x241, ((_x259 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x260 = @:tmpset0 __tmp__._0;
            _x261 = @:tmpset0 __tmp__._1;
        };
        var _x262:go.GoUInt64 = (0 : go.GoUInt64);
        var _x263:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x208, _x243, ((_x261 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x262 = @:tmpset0 __tmp__._0;
            _x263 = @:tmpset0 __tmp__._1;
        };
        var _x264:go.GoUInt64 = (0 : go.GoUInt64);
        var _x265:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x210, _x245, ((_x263 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x264 = @:tmpset0 __tmp__._0;
            _x265 = @:tmpset0 __tmp__._1;
        };
        var _x266:go.GoUInt64 = (0 : go.GoUInt64);
        var _x267:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x246, (511i64 : go.GoUInt64));
            _x267 = @:tmpset0 __tmp__._0;
            _x266 = @:tmpset0 __tmp__._1;
        };
        var _x268:go.GoUInt64 = (0 : go.GoUInt64);
        var _x269:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x246, (-1i64 : go.GoUInt64));
            _x269 = @:tmpset0 __tmp__._0;
            _x268 = @:tmpset0 __tmp__._1;
        };
        var _x270:go.GoUInt64 = (0 : go.GoUInt64);
        var _x271:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x246, (-1i64 : go.GoUInt64));
            _x271 = @:tmpset0 __tmp__._0;
            _x270 = @:tmpset0 __tmp__._1;
        };
        var _x272:go.GoUInt64 = (0 : go.GoUInt64);
        var _x273:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x246, (-1i64 : go.GoUInt64));
            _x273 = @:tmpset0 __tmp__._0;
            _x272 = @:tmpset0 __tmp__._1;
        };
        var _x274:go.GoUInt64 = (0 : go.GoUInt64);
        var _x275:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x246, (-1i64 : go.GoUInt64));
            _x275 = @:tmpset0 __tmp__._0;
            _x274 = @:tmpset0 __tmp__._1;
        };
        var _x276:go.GoUInt64 = (0 : go.GoUInt64);
        var _x277:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x246, (-1i64 : go.GoUInt64));
            _x277 = @:tmpset0 __tmp__._0;
            _x276 = @:tmpset0 __tmp__._1;
        };
        var _x278:go.GoUInt64 = (0 : go.GoUInt64);
        var _x279:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x246, (-1i64 : go.GoUInt64));
            _x279 = @:tmpset0 __tmp__._0;
            _x278 = @:tmpset0 __tmp__._1;
        };
        var _x280:go.GoUInt64 = (0 : go.GoUInt64);
        var _x281:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x246, (-1i64 : go.GoUInt64));
            _x281 = @:tmpset0 __tmp__._0;
            _x280 = @:tmpset0 __tmp__._1;
        };
        var _x282:go.GoUInt64 = (0 : go.GoUInt64);
        var _x283:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x246, (-1i64 : go.GoUInt64));
            _x283 = @:tmpset0 __tmp__._0;
            _x282 = @:tmpset0 __tmp__._1;
        };
        var _x284:go.GoUInt64 = (0 : go.GoUInt64);
        var _x285:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x283, _x280, (0i64 : go.GoUInt64));
            _x284 = @:tmpset0 __tmp__._0;
            _x285 = @:tmpset0 __tmp__._1;
        };
        var _x286:go.GoUInt64 = (0 : go.GoUInt64);
        var _x287:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x281, _x278, ((_x285 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x286 = @:tmpset0 __tmp__._0;
            _x287 = @:tmpset0 __tmp__._1;
        };
        var _x288:go.GoUInt64 = (0 : go.GoUInt64);
        var _x289:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x279, _x276, ((_x287 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x288 = @:tmpset0 __tmp__._0;
            _x289 = @:tmpset0 __tmp__._1;
        };
        var _x290:go.GoUInt64 = (0 : go.GoUInt64);
        var _x291:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x277, _x274, ((_x289 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x290 = @:tmpset0 __tmp__._0;
            _x291 = @:tmpset0 __tmp__._1;
        };
        var _x292:go.GoUInt64 = (0 : go.GoUInt64);
        var _x293:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x275, _x272, ((_x291 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x292 = @:tmpset0 __tmp__._0;
            _x293 = @:tmpset0 __tmp__._1;
        };
        var _x294:go.GoUInt64 = (0 : go.GoUInt64);
        var _x295:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x273, _x270, ((_x293 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x294 = @:tmpset0 __tmp__._0;
            _x295 = @:tmpset0 __tmp__._1;
        };
        var _x296:go.GoUInt64 = (0 : go.GoUInt64);
        var _x297:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x271, _x268, ((_x295 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x296 = @:tmpset0 __tmp__._0;
            _x297 = @:tmpset0 __tmp__._1;
        };
        var _x298:go.GoUInt64 = (0 : go.GoUInt64);
        var _x299:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x269, _x266, ((_x297 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x298 = @:tmpset0 __tmp__._0;
            _x299 = @:tmpset0 __tmp__._1;
        };
        var _x300 = ((((_x299 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x267 : go.GoUInt64) : go.GoUInt64);
        var _x302:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x246, _x282, (0i64 : go.GoUInt64));
            _x302 = @:tmpset0 __tmp__._1;
        };
        var _x303:go.GoUInt64 = (0 : go.GoUInt64);
        var _x304:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x248, _x284, ((_x302 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x303 = @:tmpset0 __tmp__._0;
            _x304 = @:tmpset0 __tmp__._1;
        };
        var _x305:go.GoUInt64 = (0 : go.GoUInt64);
        var _x306:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x250, _x286, ((_x304 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x305 = @:tmpset0 __tmp__._0;
            _x306 = @:tmpset0 __tmp__._1;
        };
        var _x307:go.GoUInt64 = (0 : go.GoUInt64);
        var _x308:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x252, _x288, ((_x306 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x307 = @:tmpset0 __tmp__._0;
            _x308 = @:tmpset0 __tmp__._1;
        };
        var _x309:go.GoUInt64 = (0 : go.GoUInt64);
        var _x310:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x254, _x290, ((_x308 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x309 = @:tmpset0 __tmp__._0;
            _x310 = @:tmpset0 __tmp__._1;
        };
        var _x311:go.GoUInt64 = (0 : go.GoUInt64);
        var _x312:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x256, _x292, ((_x310 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x311 = @:tmpset0 __tmp__._0;
            _x312 = @:tmpset0 __tmp__._1;
        };
        var _x313:go.GoUInt64 = (0 : go.GoUInt64);
        var _x314:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x258, _x294, ((_x312 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x313 = @:tmpset0 __tmp__._0;
            _x314 = @:tmpset0 __tmp__._1;
        };
        var _x315:go.GoUInt64 = (0 : go.GoUInt64);
        var _x316:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x260, _x296, ((_x314 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x315 = @:tmpset0 __tmp__._0;
            _x316 = @:tmpset0 __tmp__._1;
        };
        var _x317:go.GoUInt64 = (0 : go.GoUInt64);
        var _x318:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x262, _x298, ((_x316 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x317 = @:tmpset0 __tmp__._0;
            _x318 = @:tmpset0 __tmp__._1;
        };
        var _x319:go.GoUInt64 = (0 : go.GoUInt64);
        var _x320:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x264, _x300, ((_x318 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x319 = @:tmpset0 __tmp__._0;
            _x320 = @:tmpset0 __tmp__._1;
        };
        var _x321 = ((((_x320 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((_x265 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x322:go.GoUInt64 = (0 : go.GoUInt64);
        var _x323:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(8 : go.GoInt)]);
            _x323 = @:tmpset0 __tmp__._0;
            _x322 = @:tmpset0 __tmp__._1;
        };
        var _x324:go.GoUInt64 = (0 : go.GoUInt64);
        var _x325:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(7 : go.GoInt)]);
            _x325 = @:tmpset0 __tmp__._0;
            _x324 = @:tmpset0 __tmp__._1;
        };
        var _x326:go.GoUInt64 = (0 : go.GoUInt64);
        var _x327:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(6 : go.GoInt)]);
            _x327 = @:tmpset0 __tmp__._0;
            _x326 = @:tmpset0 __tmp__._1;
        };
        var _x328:go.GoUInt64 = (0 : go.GoUInt64);
        var _x329:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(5 : go.GoInt)]);
            _x329 = @:tmpset0 __tmp__._0;
            _x328 = @:tmpset0 __tmp__._1;
        };
        var _x330:go.GoUInt64 = (0 : go.GoUInt64);
        var _x331:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(4 : go.GoInt)]);
            _x331 = @:tmpset0 __tmp__._0;
            _x330 = @:tmpset0 __tmp__._1;
        };
        var _x332:go.GoUInt64 = (0 : go.GoUInt64);
        var _x333:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(3 : go.GoInt)]);
            _x333 = @:tmpset0 __tmp__._0;
            _x332 = @:tmpset0 __tmp__._1;
        };
        var _x334:go.GoUInt64 = (0 : go.GoUInt64);
        var _x335:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(2 : go.GoInt)]);
            _x335 = @:tmpset0 __tmp__._0;
            _x334 = @:tmpset0 __tmp__._1;
        };
        var _x336:go.GoUInt64 = (0 : go.GoUInt64);
        var _x337:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(1 : go.GoInt)]);
            _x337 = @:tmpset0 __tmp__._0;
            _x336 = @:tmpset0 __tmp__._1;
        };
        var _x338:go.GoUInt64 = (0 : go.GoUInt64);
        var _x339:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(0 : go.GoInt)]);
            _x339 = @:tmpset0 __tmp__._0;
            _x338 = @:tmpset0 __tmp__._1;
        };
        var _x340:go.GoUInt64 = (0 : go.GoUInt64);
        var _x341:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x339, _x336, (0i64 : go.GoUInt64));
            _x340 = @:tmpset0 __tmp__._0;
            _x341 = @:tmpset0 __tmp__._1;
        };
        var _x342:go.GoUInt64 = (0 : go.GoUInt64);
        var _x343:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x337, _x334, ((_x341 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x342 = @:tmpset0 __tmp__._0;
            _x343 = @:tmpset0 __tmp__._1;
        };
        var _x344:go.GoUInt64 = (0 : go.GoUInt64);
        var _x345:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x335, _x332, ((_x343 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x344 = @:tmpset0 __tmp__._0;
            _x345 = @:tmpset0 __tmp__._1;
        };
        var _x346:go.GoUInt64 = (0 : go.GoUInt64);
        var _x347:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x333, _x330, ((_x345 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x346 = @:tmpset0 __tmp__._0;
            _x347 = @:tmpset0 __tmp__._1;
        };
        var _x348:go.GoUInt64 = (0 : go.GoUInt64);
        var _x349:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x331, _x328, ((_x347 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x348 = @:tmpset0 __tmp__._0;
            _x349 = @:tmpset0 __tmp__._1;
        };
        var _x350:go.GoUInt64 = (0 : go.GoUInt64);
        var _x351:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x329, _x326, ((_x349 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x350 = @:tmpset0 __tmp__._0;
            _x351 = @:tmpset0 __tmp__._1;
        };
        var _x352:go.GoUInt64 = (0 : go.GoUInt64);
        var _x353:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x327, _x324, ((_x351 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x352 = @:tmpset0 __tmp__._0;
            _x353 = @:tmpset0 __tmp__._1;
        };
        var _x354:go.GoUInt64 = (0 : go.GoUInt64);
        var _x355:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x325, _x322, ((_x353 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x354 = @:tmpset0 __tmp__._0;
            _x355 = @:tmpset0 __tmp__._1;
        };
        var _x356 = ((((_x355 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x323 : go.GoUInt64) : go.GoUInt64);
        var _x357:go.GoUInt64 = (0 : go.GoUInt64);
        var _x358:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x303, _x338, (0i64 : go.GoUInt64));
            _x357 = @:tmpset0 __tmp__._0;
            _x358 = @:tmpset0 __tmp__._1;
        };
        var _x359:go.GoUInt64 = (0 : go.GoUInt64);
        var _x360:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x305, _x340, ((_x358 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x359 = @:tmpset0 __tmp__._0;
            _x360 = @:tmpset0 __tmp__._1;
        };
        var _x361:go.GoUInt64 = (0 : go.GoUInt64);
        var _x362:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x307, _x342, ((_x360 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x361 = @:tmpset0 __tmp__._0;
            _x362 = @:tmpset0 __tmp__._1;
        };
        var _x363:go.GoUInt64 = (0 : go.GoUInt64);
        var _x364:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x309, _x344, ((_x362 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x363 = @:tmpset0 __tmp__._0;
            _x364 = @:tmpset0 __tmp__._1;
        };
        var _x365:go.GoUInt64 = (0 : go.GoUInt64);
        var _x366:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x311, _x346, ((_x364 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x365 = @:tmpset0 __tmp__._0;
            _x366 = @:tmpset0 __tmp__._1;
        };
        var _x367:go.GoUInt64 = (0 : go.GoUInt64);
        var _x368:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x313, _x348, ((_x366 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x367 = @:tmpset0 __tmp__._0;
            _x368 = @:tmpset0 __tmp__._1;
        };
        var _x369:go.GoUInt64 = (0 : go.GoUInt64);
        var _x370:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x315, _x350, ((_x368 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x369 = @:tmpset0 __tmp__._0;
            _x370 = @:tmpset0 __tmp__._1;
        };
        var _x371:go.GoUInt64 = (0 : go.GoUInt64);
        var _x372:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x317, _x352, ((_x370 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x371 = @:tmpset0 __tmp__._0;
            _x372 = @:tmpset0 __tmp__._1;
        };
        var _x373:go.GoUInt64 = (0 : go.GoUInt64);
        var _x374:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x319, _x354, ((_x372 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x373 = @:tmpset0 __tmp__._0;
            _x374 = @:tmpset0 __tmp__._1;
        };
        var _x375:go.GoUInt64 = (0 : go.GoUInt64);
        var _x376:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x321, _x356, ((_x374 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x375 = @:tmpset0 __tmp__._0;
            _x376 = @:tmpset0 __tmp__._1;
        };
        var _x377:go.GoUInt64 = (0 : go.GoUInt64);
        var _x378:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x357, (511i64 : go.GoUInt64));
            _x378 = @:tmpset0 __tmp__._0;
            _x377 = @:tmpset0 __tmp__._1;
        };
        var _x379:go.GoUInt64 = (0 : go.GoUInt64);
        var _x380:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x357, (-1i64 : go.GoUInt64));
            _x380 = @:tmpset0 __tmp__._0;
            _x379 = @:tmpset0 __tmp__._1;
        };
        var _x381:go.GoUInt64 = (0 : go.GoUInt64);
        var _x382:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x357, (-1i64 : go.GoUInt64));
            _x382 = @:tmpset0 __tmp__._0;
            _x381 = @:tmpset0 __tmp__._1;
        };
        var _x383:go.GoUInt64 = (0 : go.GoUInt64);
        var _x384:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x357, (-1i64 : go.GoUInt64));
            _x384 = @:tmpset0 __tmp__._0;
            _x383 = @:tmpset0 __tmp__._1;
        };
        var _x385:go.GoUInt64 = (0 : go.GoUInt64);
        var _x386:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x357, (-1i64 : go.GoUInt64));
            _x386 = @:tmpset0 __tmp__._0;
            _x385 = @:tmpset0 __tmp__._1;
        };
        var _x387:go.GoUInt64 = (0 : go.GoUInt64);
        var _x388:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x357, (-1i64 : go.GoUInt64));
            _x388 = @:tmpset0 __tmp__._0;
            _x387 = @:tmpset0 __tmp__._1;
        };
        var _x389:go.GoUInt64 = (0 : go.GoUInt64);
        var _x390:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x357, (-1i64 : go.GoUInt64));
            _x390 = @:tmpset0 __tmp__._0;
            _x389 = @:tmpset0 __tmp__._1;
        };
        var _x391:go.GoUInt64 = (0 : go.GoUInt64);
        var _x392:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x357, (-1i64 : go.GoUInt64));
            _x392 = @:tmpset0 __tmp__._0;
            _x391 = @:tmpset0 __tmp__._1;
        };
        var _x393:go.GoUInt64 = (0 : go.GoUInt64);
        var _x394:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x357, (-1i64 : go.GoUInt64));
            _x394 = @:tmpset0 __tmp__._0;
            _x393 = @:tmpset0 __tmp__._1;
        };
        var _x395:go.GoUInt64 = (0 : go.GoUInt64);
        var _x396:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x394, _x391, (0i64 : go.GoUInt64));
            _x395 = @:tmpset0 __tmp__._0;
            _x396 = @:tmpset0 __tmp__._1;
        };
        var _x397:go.GoUInt64 = (0 : go.GoUInt64);
        var _x398:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x392, _x389, ((_x396 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x397 = @:tmpset0 __tmp__._0;
            _x398 = @:tmpset0 __tmp__._1;
        };
        var _x399:go.GoUInt64 = (0 : go.GoUInt64);
        var _x400:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x390, _x387, ((_x398 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x399 = @:tmpset0 __tmp__._0;
            _x400 = @:tmpset0 __tmp__._1;
        };
        var _x401:go.GoUInt64 = (0 : go.GoUInt64);
        var _x402:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x388, _x385, ((_x400 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x401 = @:tmpset0 __tmp__._0;
            _x402 = @:tmpset0 __tmp__._1;
        };
        var _x403:go.GoUInt64 = (0 : go.GoUInt64);
        var _x404:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x386, _x383, ((_x402 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x403 = @:tmpset0 __tmp__._0;
            _x404 = @:tmpset0 __tmp__._1;
        };
        var _x405:go.GoUInt64 = (0 : go.GoUInt64);
        var _x406:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x384, _x381, ((_x404 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x405 = @:tmpset0 __tmp__._0;
            _x406 = @:tmpset0 __tmp__._1;
        };
        var _x407:go.GoUInt64 = (0 : go.GoUInt64);
        var _x408:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x382, _x379, ((_x406 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x407 = @:tmpset0 __tmp__._0;
            _x408 = @:tmpset0 __tmp__._1;
        };
        var _x409:go.GoUInt64 = (0 : go.GoUInt64);
        var _x410:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x380, _x377, ((_x408 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x409 = @:tmpset0 __tmp__._0;
            _x410 = @:tmpset0 __tmp__._1;
        };
        var _x411 = ((((_x410 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x378 : go.GoUInt64) : go.GoUInt64);
        var _x413:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x357, _x393, (0i64 : go.GoUInt64));
            _x413 = @:tmpset0 __tmp__._1;
        };
        var _x414:go.GoUInt64 = (0 : go.GoUInt64);
        var _x415:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x359, _x395, ((_x413 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x414 = @:tmpset0 __tmp__._0;
            _x415 = @:tmpset0 __tmp__._1;
        };
        var _x416:go.GoUInt64 = (0 : go.GoUInt64);
        var _x417:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x361, _x397, ((_x415 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x416 = @:tmpset0 __tmp__._0;
            _x417 = @:tmpset0 __tmp__._1;
        };
        var _x418:go.GoUInt64 = (0 : go.GoUInt64);
        var _x419:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x363, _x399, ((_x417 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x418 = @:tmpset0 __tmp__._0;
            _x419 = @:tmpset0 __tmp__._1;
        };
        var _x420:go.GoUInt64 = (0 : go.GoUInt64);
        var _x421:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x365, _x401, ((_x419 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x420 = @:tmpset0 __tmp__._0;
            _x421 = @:tmpset0 __tmp__._1;
        };
        var _x422:go.GoUInt64 = (0 : go.GoUInt64);
        var _x423:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x367, _x403, ((_x421 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x422 = @:tmpset0 __tmp__._0;
            _x423 = @:tmpset0 __tmp__._1;
        };
        var _x424:go.GoUInt64 = (0 : go.GoUInt64);
        var _x425:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x369, _x405, ((_x423 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x424 = @:tmpset0 __tmp__._0;
            _x425 = @:tmpset0 __tmp__._1;
        };
        var _x426:go.GoUInt64 = (0 : go.GoUInt64);
        var _x427:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x371, _x407, ((_x425 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x426 = @:tmpset0 __tmp__._0;
            _x427 = @:tmpset0 __tmp__._1;
        };
        var _x428:go.GoUInt64 = (0 : go.GoUInt64);
        var _x429:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x373, _x409, ((_x427 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x428 = @:tmpset0 __tmp__._0;
            _x429 = @:tmpset0 __tmp__._1;
        };
        var _x430:go.GoUInt64 = (0 : go.GoUInt64);
        var _x431:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x375, _x411, ((_x429 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x430 = @:tmpset0 __tmp__._0;
            _x431 = @:tmpset0 __tmp__._1;
        };
        var _x432 = ((((_x431 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((_x376 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x433:go.GoUInt64 = (0 : go.GoUInt64);
        var _x434:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(8 : go.GoInt)]);
            _x434 = @:tmpset0 __tmp__._0;
            _x433 = @:tmpset0 __tmp__._1;
        };
        var _x435:go.GoUInt64 = (0 : go.GoUInt64);
        var _x436:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(7 : go.GoInt)]);
            _x436 = @:tmpset0 __tmp__._0;
            _x435 = @:tmpset0 __tmp__._1;
        };
        var _x437:go.GoUInt64 = (0 : go.GoUInt64);
        var _x438:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(6 : go.GoInt)]);
            _x438 = @:tmpset0 __tmp__._0;
            _x437 = @:tmpset0 __tmp__._1;
        };
        var _x439:go.GoUInt64 = (0 : go.GoUInt64);
        var _x440:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(5 : go.GoInt)]);
            _x440 = @:tmpset0 __tmp__._0;
            _x439 = @:tmpset0 __tmp__._1;
        };
        var _x441:go.GoUInt64 = (0 : go.GoUInt64);
        var _x442:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(4 : go.GoInt)]);
            _x442 = @:tmpset0 __tmp__._0;
            _x441 = @:tmpset0 __tmp__._1;
        };
        var _x443:go.GoUInt64 = (0 : go.GoUInt64);
        var _x444:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(3 : go.GoInt)]);
            _x444 = @:tmpset0 __tmp__._0;
            _x443 = @:tmpset0 __tmp__._1;
        };
        var _x445:go.GoUInt64 = (0 : go.GoUInt64);
        var _x446:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(2 : go.GoInt)]);
            _x446 = @:tmpset0 __tmp__._0;
            _x445 = @:tmpset0 __tmp__._1;
        };
        var _x447:go.GoUInt64 = (0 : go.GoUInt64);
        var _x448:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(1 : go.GoInt)]);
            _x448 = @:tmpset0 __tmp__._0;
            _x447 = @:tmpset0 __tmp__._1;
        };
        var _x449:go.GoUInt64 = (0 : go.GoUInt64);
        var _x450:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x4, _arg2[(0 : go.GoInt)]);
            _x450 = @:tmpset0 __tmp__._0;
            _x449 = @:tmpset0 __tmp__._1;
        };
        var _x451:go.GoUInt64 = (0 : go.GoUInt64);
        var _x452:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x450, _x447, (0i64 : go.GoUInt64));
            _x451 = @:tmpset0 __tmp__._0;
            _x452 = @:tmpset0 __tmp__._1;
        };
        var _x453:go.GoUInt64 = (0 : go.GoUInt64);
        var _x454:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x448, _x445, ((_x452 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x453 = @:tmpset0 __tmp__._0;
            _x454 = @:tmpset0 __tmp__._1;
        };
        var _x455:go.GoUInt64 = (0 : go.GoUInt64);
        var _x456:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x446, _x443, ((_x454 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x455 = @:tmpset0 __tmp__._0;
            _x456 = @:tmpset0 __tmp__._1;
        };
        var _x457:go.GoUInt64 = (0 : go.GoUInt64);
        var _x458:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x444, _x441, ((_x456 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x457 = @:tmpset0 __tmp__._0;
            _x458 = @:tmpset0 __tmp__._1;
        };
        var _x459:go.GoUInt64 = (0 : go.GoUInt64);
        var _x460:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x442, _x439, ((_x458 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x459 = @:tmpset0 __tmp__._0;
            _x460 = @:tmpset0 __tmp__._1;
        };
        var _x461:go.GoUInt64 = (0 : go.GoUInt64);
        var _x462:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x440, _x437, ((_x460 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x461 = @:tmpset0 __tmp__._0;
            _x462 = @:tmpset0 __tmp__._1;
        };
        var _x463:go.GoUInt64 = (0 : go.GoUInt64);
        var _x464:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x438, _x435, ((_x462 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x463 = @:tmpset0 __tmp__._0;
            _x464 = @:tmpset0 __tmp__._1;
        };
        var _x465:go.GoUInt64 = (0 : go.GoUInt64);
        var _x466:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x436, _x433, ((_x464 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x465 = @:tmpset0 __tmp__._0;
            _x466 = @:tmpset0 __tmp__._1;
        };
        var _x467 = ((((_x466 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x434 : go.GoUInt64) : go.GoUInt64);
        var _x468:go.GoUInt64 = (0 : go.GoUInt64);
        var _x469:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x414, _x449, (0i64 : go.GoUInt64));
            _x468 = @:tmpset0 __tmp__._0;
            _x469 = @:tmpset0 __tmp__._1;
        };
        var _x470:go.GoUInt64 = (0 : go.GoUInt64);
        var _x471:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x416, _x451, ((_x469 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x470 = @:tmpset0 __tmp__._0;
            _x471 = @:tmpset0 __tmp__._1;
        };
        var _x472:go.GoUInt64 = (0 : go.GoUInt64);
        var _x473:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x418, _x453, ((_x471 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x472 = @:tmpset0 __tmp__._0;
            _x473 = @:tmpset0 __tmp__._1;
        };
        var _x474:go.GoUInt64 = (0 : go.GoUInt64);
        var _x475:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x420, _x455, ((_x473 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x474 = @:tmpset0 __tmp__._0;
            _x475 = @:tmpset0 __tmp__._1;
        };
        var _x476:go.GoUInt64 = (0 : go.GoUInt64);
        var _x477:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x422, _x457, ((_x475 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x476 = @:tmpset0 __tmp__._0;
            _x477 = @:tmpset0 __tmp__._1;
        };
        var _x478:go.GoUInt64 = (0 : go.GoUInt64);
        var _x479:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x424, _x459, ((_x477 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x478 = @:tmpset0 __tmp__._0;
            _x479 = @:tmpset0 __tmp__._1;
        };
        var _x480:go.GoUInt64 = (0 : go.GoUInt64);
        var _x481:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x426, _x461, ((_x479 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x480 = @:tmpset0 __tmp__._0;
            _x481 = @:tmpset0 __tmp__._1;
        };
        var _x482:go.GoUInt64 = (0 : go.GoUInt64);
        var _x483:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x428, _x463, ((_x481 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x482 = @:tmpset0 __tmp__._0;
            _x483 = @:tmpset0 __tmp__._1;
        };
        var _x484:go.GoUInt64 = (0 : go.GoUInt64);
        var _x485:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x430, _x465, ((_x483 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x484 = @:tmpset0 __tmp__._0;
            _x485 = @:tmpset0 __tmp__._1;
        };
        var _x486:go.GoUInt64 = (0 : go.GoUInt64);
        var _x487:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x432, _x467, ((_x485 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x486 = @:tmpset0 __tmp__._0;
            _x487 = @:tmpset0 __tmp__._1;
        };
        var _x488:go.GoUInt64 = (0 : go.GoUInt64);
        var _x489:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x468, (511i64 : go.GoUInt64));
            _x489 = @:tmpset0 __tmp__._0;
            _x488 = @:tmpset0 __tmp__._1;
        };
        var _x490:go.GoUInt64 = (0 : go.GoUInt64);
        var _x491:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x468, (-1i64 : go.GoUInt64));
            _x491 = @:tmpset0 __tmp__._0;
            _x490 = @:tmpset0 __tmp__._1;
        };
        var _x492:go.GoUInt64 = (0 : go.GoUInt64);
        var _x493:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x468, (-1i64 : go.GoUInt64));
            _x493 = @:tmpset0 __tmp__._0;
            _x492 = @:tmpset0 __tmp__._1;
        };
        var _x494:go.GoUInt64 = (0 : go.GoUInt64);
        var _x495:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x468, (-1i64 : go.GoUInt64));
            _x495 = @:tmpset0 __tmp__._0;
            _x494 = @:tmpset0 __tmp__._1;
        };
        var _x496:go.GoUInt64 = (0 : go.GoUInt64);
        var _x497:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x468, (-1i64 : go.GoUInt64));
            _x497 = @:tmpset0 __tmp__._0;
            _x496 = @:tmpset0 __tmp__._1;
        };
        var _x498:go.GoUInt64 = (0 : go.GoUInt64);
        var _x499:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x468, (-1i64 : go.GoUInt64));
            _x499 = @:tmpset0 __tmp__._0;
            _x498 = @:tmpset0 __tmp__._1;
        };
        var _x500:go.GoUInt64 = (0 : go.GoUInt64);
        var _x501:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x468, (-1i64 : go.GoUInt64));
            _x501 = @:tmpset0 __tmp__._0;
            _x500 = @:tmpset0 __tmp__._1;
        };
        var _x502:go.GoUInt64 = (0 : go.GoUInt64);
        var _x503:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x468, (-1i64 : go.GoUInt64));
            _x503 = @:tmpset0 __tmp__._0;
            _x502 = @:tmpset0 __tmp__._1;
        };
        var _x504:go.GoUInt64 = (0 : go.GoUInt64);
        var _x505:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x468, (-1i64 : go.GoUInt64));
            _x505 = @:tmpset0 __tmp__._0;
            _x504 = @:tmpset0 __tmp__._1;
        };
        var _x506:go.GoUInt64 = (0 : go.GoUInt64);
        var _x507:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x505, _x502, (0i64 : go.GoUInt64));
            _x506 = @:tmpset0 __tmp__._0;
            _x507 = @:tmpset0 __tmp__._1;
        };
        var _x508:go.GoUInt64 = (0 : go.GoUInt64);
        var _x509:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x503, _x500, ((_x507 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x508 = @:tmpset0 __tmp__._0;
            _x509 = @:tmpset0 __tmp__._1;
        };
        var _x510:go.GoUInt64 = (0 : go.GoUInt64);
        var _x511:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x501, _x498, ((_x509 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x510 = @:tmpset0 __tmp__._0;
            _x511 = @:tmpset0 __tmp__._1;
        };
        var _x512:go.GoUInt64 = (0 : go.GoUInt64);
        var _x513:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x499, _x496, ((_x511 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x512 = @:tmpset0 __tmp__._0;
            _x513 = @:tmpset0 __tmp__._1;
        };
        var _x514:go.GoUInt64 = (0 : go.GoUInt64);
        var _x515:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x497, _x494, ((_x513 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x514 = @:tmpset0 __tmp__._0;
            _x515 = @:tmpset0 __tmp__._1;
        };
        var _x516:go.GoUInt64 = (0 : go.GoUInt64);
        var _x517:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x495, _x492, ((_x515 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x516 = @:tmpset0 __tmp__._0;
            _x517 = @:tmpset0 __tmp__._1;
        };
        var _x518:go.GoUInt64 = (0 : go.GoUInt64);
        var _x519:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x493, _x490, ((_x517 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x518 = @:tmpset0 __tmp__._0;
            _x519 = @:tmpset0 __tmp__._1;
        };
        var _x520:go.GoUInt64 = (0 : go.GoUInt64);
        var _x521:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x491, _x488, ((_x519 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x520 = @:tmpset0 __tmp__._0;
            _x521 = @:tmpset0 __tmp__._1;
        };
        var _x522 = ((((_x521 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x489 : go.GoUInt64) : go.GoUInt64);
        var _x524:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x468, _x504, (0i64 : go.GoUInt64));
            _x524 = @:tmpset0 __tmp__._1;
        };
        var _x525:go.GoUInt64 = (0 : go.GoUInt64);
        var _x526:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x470, _x506, ((_x524 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x525 = @:tmpset0 __tmp__._0;
            _x526 = @:tmpset0 __tmp__._1;
        };
        var _x527:go.GoUInt64 = (0 : go.GoUInt64);
        var _x528:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x472, _x508, ((_x526 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x527 = @:tmpset0 __tmp__._0;
            _x528 = @:tmpset0 __tmp__._1;
        };
        var _x529:go.GoUInt64 = (0 : go.GoUInt64);
        var _x530:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x474, _x510, ((_x528 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x529 = @:tmpset0 __tmp__._0;
            _x530 = @:tmpset0 __tmp__._1;
        };
        var _x531:go.GoUInt64 = (0 : go.GoUInt64);
        var _x532:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x476, _x512, ((_x530 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x531 = @:tmpset0 __tmp__._0;
            _x532 = @:tmpset0 __tmp__._1;
        };
        var _x533:go.GoUInt64 = (0 : go.GoUInt64);
        var _x534:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x478, _x514, ((_x532 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x533 = @:tmpset0 __tmp__._0;
            _x534 = @:tmpset0 __tmp__._1;
        };
        var _x535:go.GoUInt64 = (0 : go.GoUInt64);
        var _x536:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x480, _x516, ((_x534 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x535 = @:tmpset0 __tmp__._0;
            _x536 = @:tmpset0 __tmp__._1;
        };
        var _x537:go.GoUInt64 = (0 : go.GoUInt64);
        var _x538:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x482, _x518, ((_x536 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x537 = @:tmpset0 __tmp__._0;
            _x538 = @:tmpset0 __tmp__._1;
        };
        var _x539:go.GoUInt64 = (0 : go.GoUInt64);
        var _x540:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x484, _x520, ((_x538 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x539 = @:tmpset0 __tmp__._0;
            _x540 = @:tmpset0 __tmp__._1;
        };
        var _x541:go.GoUInt64 = (0 : go.GoUInt64);
        var _x542:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x486, _x522, ((_x540 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x541 = @:tmpset0 __tmp__._0;
            _x542 = @:tmpset0 __tmp__._1;
        };
        var _x543 = ((((_x542 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((_x487 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x544:go.GoUInt64 = (0 : go.GoUInt64);
        var _x545:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(8 : go.GoInt)]);
            _x545 = @:tmpset0 __tmp__._0;
            _x544 = @:tmpset0 __tmp__._1;
        };
        var _x546:go.GoUInt64 = (0 : go.GoUInt64);
        var _x547:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(7 : go.GoInt)]);
            _x547 = @:tmpset0 __tmp__._0;
            _x546 = @:tmpset0 __tmp__._1;
        };
        var _x548:go.GoUInt64 = (0 : go.GoUInt64);
        var _x549:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(6 : go.GoInt)]);
            _x549 = @:tmpset0 __tmp__._0;
            _x548 = @:tmpset0 __tmp__._1;
        };
        var _x550:go.GoUInt64 = (0 : go.GoUInt64);
        var _x551:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(5 : go.GoInt)]);
            _x551 = @:tmpset0 __tmp__._0;
            _x550 = @:tmpset0 __tmp__._1;
        };
        var _x552:go.GoUInt64 = (0 : go.GoUInt64);
        var _x553:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(4 : go.GoInt)]);
            _x553 = @:tmpset0 __tmp__._0;
            _x552 = @:tmpset0 __tmp__._1;
        };
        var _x554:go.GoUInt64 = (0 : go.GoUInt64);
        var _x555:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(3 : go.GoInt)]);
            _x555 = @:tmpset0 __tmp__._0;
            _x554 = @:tmpset0 __tmp__._1;
        };
        var _x556:go.GoUInt64 = (0 : go.GoUInt64);
        var _x557:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(2 : go.GoInt)]);
            _x557 = @:tmpset0 __tmp__._0;
            _x556 = @:tmpset0 __tmp__._1;
        };
        var _x558:go.GoUInt64 = (0 : go.GoUInt64);
        var _x559:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(1 : go.GoInt)]);
            _x559 = @:tmpset0 __tmp__._0;
            _x558 = @:tmpset0 __tmp__._1;
        };
        var _x560:go.GoUInt64 = (0 : go.GoUInt64);
        var _x561:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x5, _arg2[(0 : go.GoInt)]);
            _x561 = @:tmpset0 __tmp__._0;
            _x560 = @:tmpset0 __tmp__._1;
        };
        var _x562:go.GoUInt64 = (0 : go.GoUInt64);
        var _x563:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x561, _x558, (0i64 : go.GoUInt64));
            _x562 = @:tmpset0 __tmp__._0;
            _x563 = @:tmpset0 __tmp__._1;
        };
        var _x564:go.GoUInt64 = (0 : go.GoUInt64);
        var _x565:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x559, _x556, ((_x563 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x564 = @:tmpset0 __tmp__._0;
            _x565 = @:tmpset0 __tmp__._1;
        };
        var _x566:go.GoUInt64 = (0 : go.GoUInt64);
        var _x567:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x557, _x554, ((_x565 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x566 = @:tmpset0 __tmp__._0;
            _x567 = @:tmpset0 __tmp__._1;
        };
        var _x568:go.GoUInt64 = (0 : go.GoUInt64);
        var _x569:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x555, _x552, ((_x567 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x568 = @:tmpset0 __tmp__._0;
            _x569 = @:tmpset0 __tmp__._1;
        };
        var _x570:go.GoUInt64 = (0 : go.GoUInt64);
        var _x571:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x553, _x550, ((_x569 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x570 = @:tmpset0 __tmp__._0;
            _x571 = @:tmpset0 __tmp__._1;
        };
        var _x572:go.GoUInt64 = (0 : go.GoUInt64);
        var _x573:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x551, _x548, ((_x571 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x572 = @:tmpset0 __tmp__._0;
            _x573 = @:tmpset0 __tmp__._1;
        };
        var _x574:go.GoUInt64 = (0 : go.GoUInt64);
        var _x575:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x549, _x546, ((_x573 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x574 = @:tmpset0 __tmp__._0;
            _x575 = @:tmpset0 __tmp__._1;
        };
        var _x576:go.GoUInt64 = (0 : go.GoUInt64);
        var _x577:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x547, _x544, ((_x575 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x576 = @:tmpset0 __tmp__._0;
            _x577 = @:tmpset0 __tmp__._1;
        };
        var _x578 = ((((_x577 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x545 : go.GoUInt64) : go.GoUInt64);
        var _x579:go.GoUInt64 = (0 : go.GoUInt64);
        var _x580:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x525, _x560, (0i64 : go.GoUInt64));
            _x579 = @:tmpset0 __tmp__._0;
            _x580 = @:tmpset0 __tmp__._1;
        };
        var _x581:go.GoUInt64 = (0 : go.GoUInt64);
        var _x582:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x527, _x562, ((_x580 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x581 = @:tmpset0 __tmp__._0;
            _x582 = @:tmpset0 __tmp__._1;
        };
        var _x583:go.GoUInt64 = (0 : go.GoUInt64);
        var _x584:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x529, _x564, ((_x582 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x583 = @:tmpset0 __tmp__._0;
            _x584 = @:tmpset0 __tmp__._1;
        };
        var _x585:go.GoUInt64 = (0 : go.GoUInt64);
        var _x586:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x531, _x566, ((_x584 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x585 = @:tmpset0 __tmp__._0;
            _x586 = @:tmpset0 __tmp__._1;
        };
        var _x587:go.GoUInt64 = (0 : go.GoUInt64);
        var _x588:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x533, _x568, ((_x586 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x587 = @:tmpset0 __tmp__._0;
            _x588 = @:tmpset0 __tmp__._1;
        };
        var _x589:go.GoUInt64 = (0 : go.GoUInt64);
        var _x590:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x535, _x570, ((_x588 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x589 = @:tmpset0 __tmp__._0;
            _x590 = @:tmpset0 __tmp__._1;
        };
        var _x591:go.GoUInt64 = (0 : go.GoUInt64);
        var _x592:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x537, _x572, ((_x590 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x591 = @:tmpset0 __tmp__._0;
            _x592 = @:tmpset0 __tmp__._1;
        };
        var _x593:go.GoUInt64 = (0 : go.GoUInt64);
        var _x594:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x539, _x574, ((_x592 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x593 = @:tmpset0 __tmp__._0;
            _x594 = @:tmpset0 __tmp__._1;
        };
        var _x595:go.GoUInt64 = (0 : go.GoUInt64);
        var _x596:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x541, _x576, ((_x594 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x595 = @:tmpset0 __tmp__._0;
            _x596 = @:tmpset0 __tmp__._1;
        };
        var _x597:go.GoUInt64 = (0 : go.GoUInt64);
        var _x598:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x543, _x578, ((_x596 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x597 = @:tmpset0 __tmp__._0;
            _x598 = @:tmpset0 __tmp__._1;
        };
        var _x599:go.GoUInt64 = (0 : go.GoUInt64);
        var _x600:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x579, (511i64 : go.GoUInt64));
            _x600 = @:tmpset0 __tmp__._0;
            _x599 = @:tmpset0 __tmp__._1;
        };
        var _x601:go.GoUInt64 = (0 : go.GoUInt64);
        var _x602:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x579, (-1i64 : go.GoUInt64));
            _x602 = @:tmpset0 __tmp__._0;
            _x601 = @:tmpset0 __tmp__._1;
        };
        var _x603:go.GoUInt64 = (0 : go.GoUInt64);
        var _x604:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x579, (-1i64 : go.GoUInt64));
            _x604 = @:tmpset0 __tmp__._0;
            _x603 = @:tmpset0 __tmp__._1;
        };
        var _x605:go.GoUInt64 = (0 : go.GoUInt64);
        var _x606:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x579, (-1i64 : go.GoUInt64));
            _x606 = @:tmpset0 __tmp__._0;
            _x605 = @:tmpset0 __tmp__._1;
        };
        var _x607:go.GoUInt64 = (0 : go.GoUInt64);
        var _x608:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x579, (-1i64 : go.GoUInt64));
            _x608 = @:tmpset0 __tmp__._0;
            _x607 = @:tmpset0 __tmp__._1;
        };
        var _x609:go.GoUInt64 = (0 : go.GoUInt64);
        var _x610:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x579, (-1i64 : go.GoUInt64));
            _x610 = @:tmpset0 __tmp__._0;
            _x609 = @:tmpset0 __tmp__._1;
        };
        var _x611:go.GoUInt64 = (0 : go.GoUInt64);
        var _x612:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x579, (-1i64 : go.GoUInt64));
            _x612 = @:tmpset0 __tmp__._0;
            _x611 = @:tmpset0 __tmp__._1;
        };
        var _x613:go.GoUInt64 = (0 : go.GoUInt64);
        var _x614:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x579, (-1i64 : go.GoUInt64));
            _x614 = @:tmpset0 __tmp__._0;
            _x613 = @:tmpset0 __tmp__._1;
        };
        var _x615:go.GoUInt64 = (0 : go.GoUInt64);
        var _x616:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x579, (-1i64 : go.GoUInt64));
            _x616 = @:tmpset0 __tmp__._0;
            _x615 = @:tmpset0 __tmp__._1;
        };
        var _x617:go.GoUInt64 = (0 : go.GoUInt64);
        var _x618:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x616, _x613, (0i64 : go.GoUInt64));
            _x617 = @:tmpset0 __tmp__._0;
            _x618 = @:tmpset0 __tmp__._1;
        };
        var _x619:go.GoUInt64 = (0 : go.GoUInt64);
        var _x620:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x614, _x611, ((_x618 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x619 = @:tmpset0 __tmp__._0;
            _x620 = @:tmpset0 __tmp__._1;
        };
        var _x621:go.GoUInt64 = (0 : go.GoUInt64);
        var _x622:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x612, _x609, ((_x620 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x621 = @:tmpset0 __tmp__._0;
            _x622 = @:tmpset0 __tmp__._1;
        };
        var _x623:go.GoUInt64 = (0 : go.GoUInt64);
        var _x624:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x610, _x607, ((_x622 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x623 = @:tmpset0 __tmp__._0;
            _x624 = @:tmpset0 __tmp__._1;
        };
        var _x625:go.GoUInt64 = (0 : go.GoUInt64);
        var _x626:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x608, _x605, ((_x624 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x625 = @:tmpset0 __tmp__._0;
            _x626 = @:tmpset0 __tmp__._1;
        };
        var _x627:go.GoUInt64 = (0 : go.GoUInt64);
        var _x628:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x606, _x603, ((_x626 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x627 = @:tmpset0 __tmp__._0;
            _x628 = @:tmpset0 __tmp__._1;
        };
        var _x629:go.GoUInt64 = (0 : go.GoUInt64);
        var _x630:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x604, _x601, ((_x628 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x629 = @:tmpset0 __tmp__._0;
            _x630 = @:tmpset0 __tmp__._1;
        };
        var _x631:go.GoUInt64 = (0 : go.GoUInt64);
        var _x632:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x602, _x599, ((_x630 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x631 = @:tmpset0 __tmp__._0;
            _x632 = @:tmpset0 __tmp__._1;
        };
        var _x633 = ((((_x632 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x600 : go.GoUInt64) : go.GoUInt64);
        var _x635:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x579, _x615, (0i64 : go.GoUInt64));
            _x635 = @:tmpset0 __tmp__._1;
        };
        var _x636:go.GoUInt64 = (0 : go.GoUInt64);
        var _x637:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x581, _x617, ((_x635 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x636 = @:tmpset0 __tmp__._0;
            _x637 = @:tmpset0 __tmp__._1;
        };
        var _x638:go.GoUInt64 = (0 : go.GoUInt64);
        var _x639:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x583, _x619, ((_x637 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x638 = @:tmpset0 __tmp__._0;
            _x639 = @:tmpset0 __tmp__._1;
        };
        var _x640:go.GoUInt64 = (0 : go.GoUInt64);
        var _x641:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x585, _x621, ((_x639 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x640 = @:tmpset0 __tmp__._0;
            _x641 = @:tmpset0 __tmp__._1;
        };
        var _x642:go.GoUInt64 = (0 : go.GoUInt64);
        var _x643:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x587, _x623, ((_x641 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x642 = @:tmpset0 __tmp__._0;
            _x643 = @:tmpset0 __tmp__._1;
        };
        var _x644:go.GoUInt64 = (0 : go.GoUInt64);
        var _x645:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x589, _x625, ((_x643 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x644 = @:tmpset0 __tmp__._0;
            _x645 = @:tmpset0 __tmp__._1;
        };
        var _x646:go.GoUInt64 = (0 : go.GoUInt64);
        var _x647:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x591, _x627, ((_x645 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x646 = @:tmpset0 __tmp__._0;
            _x647 = @:tmpset0 __tmp__._1;
        };
        var _x648:go.GoUInt64 = (0 : go.GoUInt64);
        var _x649:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x593, _x629, ((_x647 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x648 = @:tmpset0 __tmp__._0;
            _x649 = @:tmpset0 __tmp__._1;
        };
        var _x650:go.GoUInt64 = (0 : go.GoUInt64);
        var _x651:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x595, _x631, ((_x649 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x650 = @:tmpset0 __tmp__._0;
            _x651 = @:tmpset0 __tmp__._1;
        };
        var _x652:go.GoUInt64 = (0 : go.GoUInt64);
        var _x653:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x597, _x633, ((_x651 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x652 = @:tmpset0 __tmp__._0;
            _x653 = @:tmpset0 __tmp__._1;
        };
        var _x654 = ((((_x653 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((_x598 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x655:go.GoUInt64 = (0 : go.GoUInt64);
        var _x656:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(8 : go.GoInt)]);
            _x656 = @:tmpset0 __tmp__._0;
            _x655 = @:tmpset0 __tmp__._1;
        };
        var _x657:go.GoUInt64 = (0 : go.GoUInt64);
        var _x658:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(7 : go.GoInt)]);
            _x658 = @:tmpset0 __tmp__._0;
            _x657 = @:tmpset0 __tmp__._1;
        };
        var _x659:go.GoUInt64 = (0 : go.GoUInt64);
        var _x660:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(6 : go.GoInt)]);
            _x660 = @:tmpset0 __tmp__._0;
            _x659 = @:tmpset0 __tmp__._1;
        };
        var _x661:go.GoUInt64 = (0 : go.GoUInt64);
        var _x662:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(5 : go.GoInt)]);
            _x662 = @:tmpset0 __tmp__._0;
            _x661 = @:tmpset0 __tmp__._1;
        };
        var _x663:go.GoUInt64 = (0 : go.GoUInt64);
        var _x664:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(4 : go.GoInt)]);
            _x664 = @:tmpset0 __tmp__._0;
            _x663 = @:tmpset0 __tmp__._1;
        };
        var _x665:go.GoUInt64 = (0 : go.GoUInt64);
        var _x666:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(3 : go.GoInt)]);
            _x666 = @:tmpset0 __tmp__._0;
            _x665 = @:tmpset0 __tmp__._1;
        };
        var _x667:go.GoUInt64 = (0 : go.GoUInt64);
        var _x668:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(2 : go.GoInt)]);
            _x668 = @:tmpset0 __tmp__._0;
            _x667 = @:tmpset0 __tmp__._1;
        };
        var _x669:go.GoUInt64 = (0 : go.GoUInt64);
        var _x670:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(1 : go.GoInt)]);
            _x670 = @:tmpset0 __tmp__._0;
            _x669 = @:tmpset0 __tmp__._1;
        };
        var _x671:go.GoUInt64 = (0 : go.GoUInt64);
        var _x672:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x6, _arg2[(0 : go.GoInt)]);
            _x672 = @:tmpset0 __tmp__._0;
            _x671 = @:tmpset0 __tmp__._1;
        };
        var _x673:go.GoUInt64 = (0 : go.GoUInt64);
        var _x674:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x672, _x669, (0i64 : go.GoUInt64));
            _x673 = @:tmpset0 __tmp__._0;
            _x674 = @:tmpset0 __tmp__._1;
        };
        var _x675:go.GoUInt64 = (0 : go.GoUInt64);
        var _x676:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x670, _x667, ((_x674 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x675 = @:tmpset0 __tmp__._0;
            _x676 = @:tmpset0 __tmp__._1;
        };
        var _x677:go.GoUInt64 = (0 : go.GoUInt64);
        var _x678:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x668, _x665, ((_x676 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x677 = @:tmpset0 __tmp__._0;
            _x678 = @:tmpset0 __tmp__._1;
        };
        var _x679:go.GoUInt64 = (0 : go.GoUInt64);
        var _x680:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x666, _x663, ((_x678 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x679 = @:tmpset0 __tmp__._0;
            _x680 = @:tmpset0 __tmp__._1;
        };
        var _x681:go.GoUInt64 = (0 : go.GoUInt64);
        var _x682:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x664, _x661, ((_x680 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x681 = @:tmpset0 __tmp__._0;
            _x682 = @:tmpset0 __tmp__._1;
        };
        var _x683:go.GoUInt64 = (0 : go.GoUInt64);
        var _x684:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x662, _x659, ((_x682 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x683 = @:tmpset0 __tmp__._0;
            _x684 = @:tmpset0 __tmp__._1;
        };
        var _x685:go.GoUInt64 = (0 : go.GoUInt64);
        var _x686:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x660, _x657, ((_x684 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x685 = @:tmpset0 __tmp__._0;
            _x686 = @:tmpset0 __tmp__._1;
        };
        var _x687:go.GoUInt64 = (0 : go.GoUInt64);
        var _x688:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x658, _x655, ((_x686 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x687 = @:tmpset0 __tmp__._0;
            _x688 = @:tmpset0 __tmp__._1;
        };
        var _x689 = ((((_x688 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x656 : go.GoUInt64) : go.GoUInt64);
        var _x690:go.GoUInt64 = (0 : go.GoUInt64);
        var _x691:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x636, _x671, (0i64 : go.GoUInt64));
            _x690 = @:tmpset0 __tmp__._0;
            _x691 = @:tmpset0 __tmp__._1;
        };
        var _x692:go.GoUInt64 = (0 : go.GoUInt64);
        var _x693:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x638, _x673, ((_x691 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x692 = @:tmpset0 __tmp__._0;
            _x693 = @:tmpset0 __tmp__._1;
        };
        var _x694:go.GoUInt64 = (0 : go.GoUInt64);
        var _x695:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x640, _x675, ((_x693 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x694 = @:tmpset0 __tmp__._0;
            _x695 = @:tmpset0 __tmp__._1;
        };
        var _x696:go.GoUInt64 = (0 : go.GoUInt64);
        var _x697:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x642, _x677, ((_x695 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x696 = @:tmpset0 __tmp__._0;
            _x697 = @:tmpset0 __tmp__._1;
        };
        var _x698:go.GoUInt64 = (0 : go.GoUInt64);
        var _x699:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x644, _x679, ((_x697 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x698 = @:tmpset0 __tmp__._0;
            _x699 = @:tmpset0 __tmp__._1;
        };
        var _x700:go.GoUInt64 = (0 : go.GoUInt64);
        var _x701:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x646, _x681, ((_x699 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x700 = @:tmpset0 __tmp__._0;
            _x701 = @:tmpset0 __tmp__._1;
        };
        var _x702:go.GoUInt64 = (0 : go.GoUInt64);
        var _x703:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x648, _x683, ((_x701 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x702 = @:tmpset0 __tmp__._0;
            _x703 = @:tmpset0 __tmp__._1;
        };
        var _x704:go.GoUInt64 = (0 : go.GoUInt64);
        var _x705:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x650, _x685, ((_x703 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x704 = @:tmpset0 __tmp__._0;
            _x705 = @:tmpset0 __tmp__._1;
        };
        var _x706:go.GoUInt64 = (0 : go.GoUInt64);
        var _x707:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x652, _x687, ((_x705 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x706 = @:tmpset0 __tmp__._0;
            _x707 = @:tmpset0 __tmp__._1;
        };
        var _x708:go.GoUInt64 = (0 : go.GoUInt64);
        var _x709:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x654, _x689, ((_x707 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x708 = @:tmpset0 __tmp__._0;
            _x709 = @:tmpset0 __tmp__._1;
        };
        var _x710:go.GoUInt64 = (0 : go.GoUInt64);
        var _x711:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x690, (511i64 : go.GoUInt64));
            _x711 = @:tmpset0 __tmp__._0;
            _x710 = @:tmpset0 __tmp__._1;
        };
        var _x712:go.GoUInt64 = (0 : go.GoUInt64);
        var _x713:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x690, (-1i64 : go.GoUInt64));
            _x713 = @:tmpset0 __tmp__._0;
            _x712 = @:tmpset0 __tmp__._1;
        };
        var _x714:go.GoUInt64 = (0 : go.GoUInt64);
        var _x715:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x690, (-1i64 : go.GoUInt64));
            _x715 = @:tmpset0 __tmp__._0;
            _x714 = @:tmpset0 __tmp__._1;
        };
        var _x716:go.GoUInt64 = (0 : go.GoUInt64);
        var _x717:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x690, (-1i64 : go.GoUInt64));
            _x717 = @:tmpset0 __tmp__._0;
            _x716 = @:tmpset0 __tmp__._1;
        };
        var _x718:go.GoUInt64 = (0 : go.GoUInt64);
        var _x719:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x690, (-1i64 : go.GoUInt64));
            _x719 = @:tmpset0 __tmp__._0;
            _x718 = @:tmpset0 __tmp__._1;
        };
        var _x720:go.GoUInt64 = (0 : go.GoUInt64);
        var _x721:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x690, (-1i64 : go.GoUInt64));
            _x721 = @:tmpset0 __tmp__._0;
            _x720 = @:tmpset0 __tmp__._1;
        };
        var _x722:go.GoUInt64 = (0 : go.GoUInt64);
        var _x723:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x690, (-1i64 : go.GoUInt64));
            _x723 = @:tmpset0 __tmp__._0;
            _x722 = @:tmpset0 __tmp__._1;
        };
        var _x724:go.GoUInt64 = (0 : go.GoUInt64);
        var _x725:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x690, (-1i64 : go.GoUInt64));
            _x725 = @:tmpset0 __tmp__._0;
            _x724 = @:tmpset0 __tmp__._1;
        };
        var _x726:go.GoUInt64 = (0 : go.GoUInt64);
        var _x727:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x690, (-1i64 : go.GoUInt64));
            _x727 = @:tmpset0 __tmp__._0;
            _x726 = @:tmpset0 __tmp__._1;
        };
        var _x728:go.GoUInt64 = (0 : go.GoUInt64);
        var _x729:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x727, _x724, (0i64 : go.GoUInt64));
            _x728 = @:tmpset0 __tmp__._0;
            _x729 = @:tmpset0 __tmp__._1;
        };
        var _x730:go.GoUInt64 = (0 : go.GoUInt64);
        var _x731:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x725, _x722, ((_x729 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x730 = @:tmpset0 __tmp__._0;
            _x731 = @:tmpset0 __tmp__._1;
        };
        var _x732:go.GoUInt64 = (0 : go.GoUInt64);
        var _x733:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x723, _x720, ((_x731 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x732 = @:tmpset0 __tmp__._0;
            _x733 = @:tmpset0 __tmp__._1;
        };
        var _x734:go.GoUInt64 = (0 : go.GoUInt64);
        var _x735:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x721, _x718, ((_x733 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x734 = @:tmpset0 __tmp__._0;
            _x735 = @:tmpset0 __tmp__._1;
        };
        var _x736:go.GoUInt64 = (0 : go.GoUInt64);
        var _x737:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x719, _x716, ((_x735 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x736 = @:tmpset0 __tmp__._0;
            _x737 = @:tmpset0 __tmp__._1;
        };
        var _x738:go.GoUInt64 = (0 : go.GoUInt64);
        var _x739:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x717, _x714, ((_x737 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x738 = @:tmpset0 __tmp__._0;
            _x739 = @:tmpset0 __tmp__._1;
        };
        var _x740:go.GoUInt64 = (0 : go.GoUInt64);
        var _x741:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x715, _x712, ((_x739 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x740 = @:tmpset0 __tmp__._0;
            _x741 = @:tmpset0 __tmp__._1;
        };
        var _x742:go.GoUInt64 = (0 : go.GoUInt64);
        var _x743:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x713, _x710, ((_x741 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x742 = @:tmpset0 __tmp__._0;
            _x743 = @:tmpset0 __tmp__._1;
        };
        var _x744 = ((((_x743 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x711 : go.GoUInt64) : go.GoUInt64);
        var _x746:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x690, _x726, (0i64 : go.GoUInt64));
            _x746 = @:tmpset0 __tmp__._1;
        };
        var _x747:go.GoUInt64 = (0 : go.GoUInt64);
        var _x748:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x692, _x728, ((_x746 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x747 = @:tmpset0 __tmp__._0;
            _x748 = @:tmpset0 __tmp__._1;
        };
        var _x749:go.GoUInt64 = (0 : go.GoUInt64);
        var _x750:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x694, _x730, ((_x748 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x749 = @:tmpset0 __tmp__._0;
            _x750 = @:tmpset0 __tmp__._1;
        };
        var _x751:go.GoUInt64 = (0 : go.GoUInt64);
        var _x752:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x696, _x732, ((_x750 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x751 = @:tmpset0 __tmp__._0;
            _x752 = @:tmpset0 __tmp__._1;
        };
        var _x753:go.GoUInt64 = (0 : go.GoUInt64);
        var _x754:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x698, _x734, ((_x752 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x753 = @:tmpset0 __tmp__._0;
            _x754 = @:tmpset0 __tmp__._1;
        };
        var _x755:go.GoUInt64 = (0 : go.GoUInt64);
        var _x756:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x700, _x736, ((_x754 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x755 = @:tmpset0 __tmp__._0;
            _x756 = @:tmpset0 __tmp__._1;
        };
        var _x757:go.GoUInt64 = (0 : go.GoUInt64);
        var _x758:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x702, _x738, ((_x756 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x757 = @:tmpset0 __tmp__._0;
            _x758 = @:tmpset0 __tmp__._1;
        };
        var _x759:go.GoUInt64 = (0 : go.GoUInt64);
        var _x760:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x704, _x740, ((_x758 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x759 = @:tmpset0 __tmp__._0;
            _x760 = @:tmpset0 __tmp__._1;
        };
        var _x761:go.GoUInt64 = (0 : go.GoUInt64);
        var _x762:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x706, _x742, ((_x760 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x761 = @:tmpset0 __tmp__._0;
            _x762 = @:tmpset0 __tmp__._1;
        };
        var _x763:go.GoUInt64 = (0 : go.GoUInt64);
        var _x764:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x708, _x744, ((_x762 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x763 = @:tmpset0 __tmp__._0;
            _x764 = @:tmpset0 __tmp__._1;
        };
        var _x765 = ((((_x764 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((_x709 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x766:go.GoUInt64 = (0 : go.GoUInt64);
        var _x767:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x7, _arg2[(8 : go.GoInt)]);
            _x767 = @:tmpset0 __tmp__._0;
            _x766 = @:tmpset0 __tmp__._1;
        };
        var _x768:go.GoUInt64 = (0 : go.GoUInt64);
        var _x769:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x7, _arg2[(7 : go.GoInt)]);
            _x769 = @:tmpset0 __tmp__._0;
            _x768 = @:tmpset0 __tmp__._1;
        };
        var _x770:go.GoUInt64 = (0 : go.GoUInt64);
        var _x771:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x7, _arg2[(6 : go.GoInt)]);
            _x771 = @:tmpset0 __tmp__._0;
            _x770 = @:tmpset0 __tmp__._1;
        };
        var _x772:go.GoUInt64 = (0 : go.GoUInt64);
        var _x773:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x7, _arg2[(5 : go.GoInt)]);
            _x773 = @:tmpset0 __tmp__._0;
            _x772 = @:tmpset0 __tmp__._1;
        };
        var _x774:go.GoUInt64 = (0 : go.GoUInt64);
        var _x775:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x7, _arg2[(4 : go.GoInt)]);
            _x775 = @:tmpset0 __tmp__._0;
            _x774 = @:tmpset0 __tmp__._1;
        };
        var _x776:go.GoUInt64 = (0 : go.GoUInt64);
        var _x777:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x7, _arg2[(3 : go.GoInt)]);
            _x777 = @:tmpset0 __tmp__._0;
            _x776 = @:tmpset0 __tmp__._1;
        };
        var _x778:go.GoUInt64 = (0 : go.GoUInt64);
        var _x779:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x7, _arg2[(2 : go.GoInt)]);
            _x779 = @:tmpset0 __tmp__._0;
            _x778 = @:tmpset0 __tmp__._1;
        };
        var _x780:go.GoUInt64 = (0 : go.GoUInt64);
        var _x781:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x7, _arg2[(1 : go.GoInt)]);
            _x781 = @:tmpset0 __tmp__._0;
            _x780 = @:tmpset0 __tmp__._1;
        };
        var _x782:go.GoUInt64 = (0 : go.GoUInt64);
        var _x783:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x7, _arg2[(0 : go.GoInt)]);
            _x783 = @:tmpset0 __tmp__._0;
            _x782 = @:tmpset0 __tmp__._1;
        };
        var _x784:go.GoUInt64 = (0 : go.GoUInt64);
        var _x785:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x783, _x780, (0i64 : go.GoUInt64));
            _x784 = @:tmpset0 __tmp__._0;
            _x785 = @:tmpset0 __tmp__._1;
        };
        var _x786:go.GoUInt64 = (0 : go.GoUInt64);
        var _x787:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x781, _x778, ((_x785 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x786 = @:tmpset0 __tmp__._0;
            _x787 = @:tmpset0 __tmp__._1;
        };
        var _x788:go.GoUInt64 = (0 : go.GoUInt64);
        var _x789:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x779, _x776, ((_x787 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x788 = @:tmpset0 __tmp__._0;
            _x789 = @:tmpset0 __tmp__._1;
        };
        var _x790:go.GoUInt64 = (0 : go.GoUInt64);
        var _x791:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x777, _x774, ((_x789 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x790 = @:tmpset0 __tmp__._0;
            _x791 = @:tmpset0 __tmp__._1;
        };
        var _x792:go.GoUInt64 = (0 : go.GoUInt64);
        var _x793:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x775, _x772, ((_x791 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x792 = @:tmpset0 __tmp__._0;
            _x793 = @:tmpset0 __tmp__._1;
        };
        var _x794:go.GoUInt64 = (0 : go.GoUInt64);
        var _x795:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x773, _x770, ((_x793 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x794 = @:tmpset0 __tmp__._0;
            _x795 = @:tmpset0 __tmp__._1;
        };
        var _x796:go.GoUInt64 = (0 : go.GoUInt64);
        var _x797:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x771, _x768, ((_x795 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x796 = @:tmpset0 __tmp__._0;
            _x797 = @:tmpset0 __tmp__._1;
        };
        var _x798:go.GoUInt64 = (0 : go.GoUInt64);
        var _x799:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x769, _x766, ((_x797 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x798 = @:tmpset0 __tmp__._0;
            _x799 = @:tmpset0 __tmp__._1;
        };
        var _x800 = ((((_x799 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x767 : go.GoUInt64) : go.GoUInt64);
        var _x801:go.GoUInt64 = (0 : go.GoUInt64);
        var _x802:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x747, _x782, (0i64 : go.GoUInt64));
            _x801 = @:tmpset0 __tmp__._0;
            _x802 = @:tmpset0 __tmp__._1;
        };
        var _x803:go.GoUInt64 = (0 : go.GoUInt64);
        var _x804:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x749, _x784, ((_x802 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x803 = @:tmpset0 __tmp__._0;
            _x804 = @:tmpset0 __tmp__._1;
        };
        var _x805:go.GoUInt64 = (0 : go.GoUInt64);
        var _x806:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x751, _x786, ((_x804 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x805 = @:tmpset0 __tmp__._0;
            _x806 = @:tmpset0 __tmp__._1;
        };
        var _x807:go.GoUInt64 = (0 : go.GoUInt64);
        var _x808:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x753, _x788, ((_x806 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x807 = @:tmpset0 __tmp__._0;
            _x808 = @:tmpset0 __tmp__._1;
        };
        var _x809:go.GoUInt64 = (0 : go.GoUInt64);
        var _x810:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x755, _x790, ((_x808 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x809 = @:tmpset0 __tmp__._0;
            _x810 = @:tmpset0 __tmp__._1;
        };
        var _x811:go.GoUInt64 = (0 : go.GoUInt64);
        var _x812:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x757, _x792, ((_x810 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x811 = @:tmpset0 __tmp__._0;
            _x812 = @:tmpset0 __tmp__._1;
        };
        var _x813:go.GoUInt64 = (0 : go.GoUInt64);
        var _x814:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x759, _x794, ((_x812 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x813 = @:tmpset0 __tmp__._0;
            _x814 = @:tmpset0 __tmp__._1;
        };
        var _x815:go.GoUInt64 = (0 : go.GoUInt64);
        var _x816:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x761, _x796, ((_x814 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x815 = @:tmpset0 __tmp__._0;
            _x816 = @:tmpset0 __tmp__._1;
        };
        var _x817:go.GoUInt64 = (0 : go.GoUInt64);
        var _x818:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x763, _x798, ((_x816 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x817 = @:tmpset0 __tmp__._0;
            _x818 = @:tmpset0 __tmp__._1;
        };
        var _x819:go.GoUInt64 = (0 : go.GoUInt64);
        var _x820:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x765, _x800, ((_x818 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x819 = @:tmpset0 __tmp__._0;
            _x820 = @:tmpset0 __tmp__._1;
        };
        var _x821:go.GoUInt64 = (0 : go.GoUInt64);
        var _x822:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x801, (511i64 : go.GoUInt64));
            _x822 = @:tmpset0 __tmp__._0;
            _x821 = @:tmpset0 __tmp__._1;
        };
        var _x823:go.GoUInt64 = (0 : go.GoUInt64);
        var _x824:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x801, (-1i64 : go.GoUInt64));
            _x824 = @:tmpset0 __tmp__._0;
            _x823 = @:tmpset0 __tmp__._1;
        };
        var _x825:go.GoUInt64 = (0 : go.GoUInt64);
        var _x826:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x801, (-1i64 : go.GoUInt64));
            _x826 = @:tmpset0 __tmp__._0;
            _x825 = @:tmpset0 __tmp__._1;
        };
        var _x827:go.GoUInt64 = (0 : go.GoUInt64);
        var _x828:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x801, (-1i64 : go.GoUInt64));
            _x828 = @:tmpset0 __tmp__._0;
            _x827 = @:tmpset0 __tmp__._1;
        };
        var _x829:go.GoUInt64 = (0 : go.GoUInt64);
        var _x830:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x801, (-1i64 : go.GoUInt64));
            _x830 = @:tmpset0 __tmp__._0;
            _x829 = @:tmpset0 __tmp__._1;
        };
        var _x831:go.GoUInt64 = (0 : go.GoUInt64);
        var _x832:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x801, (-1i64 : go.GoUInt64));
            _x832 = @:tmpset0 __tmp__._0;
            _x831 = @:tmpset0 __tmp__._1;
        };
        var _x833:go.GoUInt64 = (0 : go.GoUInt64);
        var _x834:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x801, (-1i64 : go.GoUInt64));
            _x834 = @:tmpset0 __tmp__._0;
            _x833 = @:tmpset0 __tmp__._1;
        };
        var _x835:go.GoUInt64 = (0 : go.GoUInt64);
        var _x836:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x801, (-1i64 : go.GoUInt64));
            _x836 = @:tmpset0 __tmp__._0;
            _x835 = @:tmpset0 __tmp__._1;
        };
        var _x837:go.GoUInt64 = (0 : go.GoUInt64);
        var _x838:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x801, (-1i64 : go.GoUInt64));
            _x838 = @:tmpset0 __tmp__._0;
            _x837 = @:tmpset0 __tmp__._1;
        };
        var _x839:go.GoUInt64 = (0 : go.GoUInt64);
        var _x840:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x838, _x835, (0i64 : go.GoUInt64));
            _x839 = @:tmpset0 __tmp__._0;
            _x840 = @:tmpset0 __tmp__._1;
        };
        var _x841:go.GoUInt64 = (0 : go.GoUInt64);
        var _x842:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x836, _x833, ((_x840 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x841 = @:tmpset0 __tmp__._0;
            _x842 = @:tmpset0 __tmp__._1;
        };
        var _x843:go.GoUInt64 = (0 : go.GoUInt64);
        var _x844:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x834, _x831, ((_x842 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x843 = @:tmpset0 __tmp__._0;
            _x844 = @:tmpset0 __tmp__._1;
        };
        var _x845:go.GoUInt64 = (0 : go.GoUInt64);
        var _x846:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x832, _x829, ((_x844 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x845 = @:tmpset0 __tmp__._0;
            _x846 = @:tmpset0 __tmp__._1;
        };
        var _x847:go.GoUInt64 = (0 : go.GoUInt64);
        var _x848:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x830, _x827, ((_x846 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x847 = @:tmpset0 __tmp__._0;
            _x848 = @:tmpset0 __tmp__._1;
        };
        var _x849:go.GoUInt64 = (0 : go.GoUInt64);
        var _x850:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x828, _x825, ((_x848 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x849 = @:tmpset0 __tmp__._0;
            _x850 = @:tmpset0 __tmp__._1;
        };
        var _x851:go.GoUInt64 = (0 : go.GoUInt64);
        var _x852:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x826, _x823, ((_x850 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x851 = @:tmpset0 __tmp__._0;
            _x852 = @:tmpset0 __tmp__._1;
        };
        var _x853:go.GoUInt64 = (0 : go.GoUInt64);
        var _x854:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x824, _x821, ((_x852 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x853 = @:tmpset0 __tmp__._0;
            _x854 = @:tmpset0 __tmp__._1;
        };
        var _x855 = ((((_x854 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x822 : go.GoUInt64) : go.GoUInt64);
        var _x857:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x801, _x837, (0i64 : go.GoUInt64));
            _x857 = @:tmpset0 __tmp__._1;
        };
        var _x858:go.GoUInt64 = (0 : go.GoUInt64);
        var _x859:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x803, _x839, ((_x857 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x858 = @:tmpset0 __tmp__._0;
            _x859 = @:tmpset0 __tmp__._1;
        };
        var _x860:go.GoUInt64 = (0 : go.GoUInt64);
        var _x861:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x805, _x841, ((_x859 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x860 = @:tmpset0 __tmp__._0;
            _x861 = @:tmpset0 __tmp__._1;
        };
        var _x862:go.GoUInt64 = (0 : go.GoUInt64);
        var _x863:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x807, _x843, ((_x861 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x862 = @:tmpset0 __tmp__._0;
            _x863 = @:tmpset0 __tmp__._1;
        };
        var _x864:go.GoUInt64 = (0 : go.GoUInt64);
        var _x865:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x809, _x845, ((_x863 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x864 = @:tmpset0 __tmp__._0;
            _x865 = @:tmpset0 __tmp__._1;
        };
        var _x866:go.GoUInt64 = (0 : go.GoUInt64);
        var _x867:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x811, _x847, ((_x865 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x866 = @:tmpset0 __tmp__._0;
            _x867 = @:tmpset0 __tmp__._1;
        };
        var _x868:go.GoUInt64 = (0 : go.GoUInt64);
        var _x869:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x813, _x849, ((_x867 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x868 = @:tmpset0 __tmp__._0;
            _x869 = @:tmpset0 __tmp__._1;
        };
        var _x870:go.GoUInt64 = (0 : go.GoUInt64);
        var _x871:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x815, _x851, ((_x869 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x870 = @:tmpset0 __tmp__._0;
            _x871 = @:tmpset0 __tmp__._1;
        };
        var _x872:go.GoUInt64 = (0 : go.GoUInt64);
        var _x873:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x817, _x853, ((_x871 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x872 = @:tmpset0 __tmp__._0;
            _x873 = @:tmpset0 __tmp__._1;
        };
        var _x874:go.GoUInt64 = (0 : go.GoUInt64);
        var _x875:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x819, _x855, ((_x873 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x874 = @:tmpset0 __tmp__._0;
            _x875 = @:tmpset0 __tmp__._1;
        };
        var _x876 = ((((_x875 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((_x820 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x877:go.GoUInt64 = (0 : go.GoUInt64);
        var _x878:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x8, _arg2[(8 : go.GoInt)]);
            _x878 = @:tmpset0 __tmp__._0;
            _x877 = @:tmpset0 __tmp__._1;
        };
        var _x879:go.GoUInt64 = (0 : go.GoUInt64);
        var _x880:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x8, _arg2[(7 : go.GoInt)]);
            _x880 = @:tmpset0 __tmp__._0;
            _x879 = @:tmpset0 __tmp__._1;
        };
        var _x881:go.GoUInt64 = (0 : go.GoUInt64);
        var _x882:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x8, _arg2[(6 : go.GoInt)]);
            _x882 = @:tmpset0 __tmp__._0;
            _x881 = @:tmpset0 __tmp__._1;
        };
        var _x883:go.GoUInt64 = (0 : go.GoUInt64);
        var _x884:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x8, _arg2[(5 : go.GoInt)]);
            _x884 = @:tmpset0 __tmp__._0;
            _x883 = @:tmpset0 __tmp__._1;
        };
        var _x885:go.GoUInt64 = (0 : go.GoUInt64);
        var _x886:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x8, _arg2[(4 : go.GoInt)]);
            _x886 = @:tmpset0 __tmp__._0;
            _x885 = @:tmpset0 __tmp__._1;
        };
        var _x887:go.GoUInt64 = (0 : go.GoUInt64);
        var _x888:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x8, _arg2[(3 : go.GoInt)]);
            _x888 = @:tmpset0 __tmp__._0;
            _x887 = @:tmpset0 __tmp__._1;
        };
        var _x889:go.GoUInt64 = (0 : go.GoUInt64);
        var _x890:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x8, _arg2[(2 : go.GoInt)]);
            _x890 = @:tmpset0 __tmp__._0;
            _x889 = @:tmpset0 __tmp__._1;
        };
        var _x891:go.GoUInt64 = (0 : go.GoUInt64);
        var _x892:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x8, _arg2[(1 : go.GoInt)]);
            _x892 = @:tmpset0 __tmp__._0;
            _x891 = @:tmpset0 __tmp__._1;
        };
        var _x893:go.GoUInt64 = (0 : go.GoUInt64);
        var _x894:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x8, _arg2[(0 : go.GoInt)]);
            _x894 = @:tmpset0 __tmp__._0;
            _x893 = @:tmpset0 __tmp__._1;
        };
        var _x895:go.GoUInt64 = (0 : go.GoUInt64);
        var _x896:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x894, _x891, (0i64 : go.GoUInt64));
            _x895 = @:tmpset0 __tmp__._0;
            _x896 = @:tmpset0 __tmp__._1;
        };
        var _x897:go.GoUInt64 = (0 : go.GoUInt64);
        var _x898:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x892, _x889, ((_x896 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x897 = @:tmpset0 __tmp__._0;
            _x898 = @:tmpset0 __tmp__._1;
        };
        var _x899:go.GoUInt64 = (0 : go.GoUInt64);
        var _x900:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x890, _x887, ((_x898 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x899 = @:tmpset0 __tmp__._0;
            _x900 = @:tmpset0 __tmp__._1;
        };
        var _x901:go.GoUInt64 = (0 : go.GoUInt64);
        var _x902:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x888, _x885, ((_x900 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x901 = @:tmpset0 __tmp__._0;
            _x902 = @:tmpset0 __tmp__._1;
        };
        var _x903:go.GoUInt64 = (0 : go.GoUInt64);
        var _x904:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x886, _x883, ((_x902 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x903 = @:tmpset0 __tmp__._0;
            _x904 = @:tmpset0 __tmp__._1;
        };
        var _x905:go.GoUInt64 = (0 : go.GoUInt64);
        var _x906:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x884, _x881, ((_x904 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x905 = @:tmpset0 __tmp__._0;
            _x906 = @:tmpset0 __tmp__._1;
        };
        var _x907:go.GoUInt64 = (0 : go.GoUInt64);
        var _x908:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x882, _x879, ((_x906 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x907 = @:tmpset0 __tmp__._0;
            _x908 = @:tmpset0 __tmp__._1;
        };
        var _x909:go.GoUInt64 = (0 : go.GoUInt64);
        var _x910:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x880, _x877, ((_x908 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x909 = @:tmpset0 __tmp__._0;
            _x910 = @:tmpset0 __tmp__._1;
        };
        var _x911 = ((((_x910 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x878 : go.GoUInt64) : go.GoUInt64);
        var _x912:go.GoUInt64 = (0 : go.GoUInt64);
        var _x913:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x858, _x893, (0i64 : go.GoUInt64));
            _x912 = @:tmpset0 __tmp__._0;
            _x913 = @:tmpset0 __tmp__._1;
        };
        var _x914:go.GoUInt64 = (0 : go.GoUInt64);
        var _x915:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x860, _x895, ((_x913 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x914 = @:tmpset0 __tmp__._0;
            _x915 = @:tmpset0 __tmp__._1;
        };
        var _x916:go.GoUInt64 = (0 : go.GoUInt64);
        var _x917:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x862, _x897, ((_x915 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x916 = @:tmpset0 __tmp__._0;
            _x917 = @:tmpset0 __tmp__._1;
        };
        var _x918:go.GoUInt64 = (0 : go.GoUInt64);
        var _x919:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x864, _x899, ((_x917 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x918 = @:tmpset0 __tmp__._0;
            _x919 = @:tmpset0 __tmp__._1;
        };
        var _x920:go.GoUInt64 = (0 : go.GoUInt64);
        var _x921:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x866, _x901, ((_x919 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x920 = @:tmpset0 __tmp__._0;
            _x921 = @:tmpset0 __tmp__._1;
        };
        var _x922:go.GoUInt64 = (0 : go.GoUInt64);
        var _x923:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x868, _x903, ((_x921 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x922 = @:tmpset0 __tmp__._0;
            _x923 = @:tmpset0 __tmp__._1;
        };
        var _x924:go.GoUInt64 = (0 : go.GoUInt64);
        var _x925:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x870, _x905, ((_x923 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x924 = @:tmpset0 __tmp__._0;
            _x925 = @:tmpset0 __tmp__._1;
        };
        var _x926:go.GoUInt64 = (0 : go.GoUInt64);
        var _x927:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x872, _x907, ((_x925 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x926 = @:tmpset0 __tmp__._0;
            _x927 = @:tmpset0 __tmp__._1;
        };
        var _x928:go.GoUInt64 = (0 : go.GoUInt64);
        var _x929:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x874, _x909, ((_x927 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x928 = @:tmpset0 __tmp__._0;
            _x929 = @:tmpset0 __tmp__._1;
        };
        var _x930:go.GoUInt64 = (0 : go.GoUInt64);
        var _x931:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x876, _x911, ((_x929 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x930 = @:tmpset0 __tmp__._0;
            _x931 = @:tmpset0 __tmp__._1;
        };
        var _x932:go.GoUInt64 = (0 : go.GoUInt64);
        var _x933:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x912, (511i64 : go.GoUInt64));
            _x933 = @:tmpset0 __tmp__._0;
            _x932 = @:tmpset0 __tmp__._1;
        };
        var _x934:go.GoUInt64 = (0 : go.GoUInt64);
        var _x935:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x912, (-1i64 : go.GoUInt64));
            _x935 = @:tmpset0 __tmp__._0;
            _x934 = @:tmpset0 __tmp__._1;
        };
        var _x936:go.GoUInt64 = (0 : go.GoUInt64);
        var _x937:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x912, (-1i64 : go.GoUInt64));
            _x937 = @:tmpset0 __tmp__._0;
            _x936 = @:tmpset0 __tmp__._1;
        };
        var _x938:go.GoUInt64 = (0 : go.GoUInt64);
        var _x939:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x912, (-1i64 : go.GoUInt64));
            _x939 = @:tmpset0 __tmp__._0;
            _x938 = @:tmpset0 __tmp__._1;
        };
        var _x940:go.GoUInt64 = (0 : go.GoUInt64);
        var _x941:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x912, (-1i64 : go.GoUInt64));
            _x941 = @:tmpset0 __tmp__._0;
            _x940 = @:tmpset0 __tmp__._1;
        };
        var _x942:go.GoUInt64 = (0 : go.GoUInt64);
        var _x943:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x912, (-1i64 : go.GoUInt64));
            _x943 = @:tmpset0 __tmp__._0;
            _x942 = @:tmpset0 __tmp__._1;
        };
        var _x944:go.GoUInt64 = (0 : go.GoUInt64);
        var _x945:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x912, (-1i64 : go.GoUInt64));
            _x945 = @:tmpset0 __tmp__._0;
            _x944 = @:tmpset0 __tmp__._1;
        };
        var _x946:go.GoUInt64 = (0 : go.GoUInt64);
        var _x947:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x912, (-1i64 : go.GoUInt64));
            _x947 = @:tmpset0 __tmp__._0;
            _x946 = @:tmpset0 __tmp__._1;
        };
        var _x948:go.GoUInt64 = (0 : go.GoUInt64);
        var _x949:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x912, (-1i64 : go.GoUInt64));
            _x949 = @:tmpset0 __tmp__._0;
            _x948 = @:tmpset0 __tmp__._1;
        };
        var _x950:go.GoUInt64 = (0 : go.GoUInt64);
        var _x951:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x949, _x946, (0i64 : go.GoUInt64));
            _x950 = @:tmpset0 __tmp__._0;
            _x951 = @:tmpset0 __tmp__._1;
        };
        var _x952:go.GoUInt64 = (0 : go.GoUInt64);
        var _x953:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x947, _x944, ((_x951 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x952 = @:tmpset0 __tmp__._0;
            _x953 = @:tmpset0 __tmp__._1;
        };
        var _x954:go.GoUInt64 = (0 : go.GoUInt64);
        var _x955:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x945, _x942, ((_x953 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x954 = @:tmpset0 __tmp__._0;
            _x955 = @:tmpset0 __tmp__._1;
        };
        var _x956:go.GoUInt64 = (0 : go.GoUInt64);
        var _x957:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x943, _x940, ((_x955 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x956 = @:tmpset0 __tmp__._0;
            _x957 = @:tmpset0 __tmp__._1;
        };
        var _x958:go.GoUInt64 = (0 : go.GoUInt64);
        var _x959:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x941, _x938, ((_x957 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x958 = @:tmpset0 __tmp__._0;
            _x959 = @:tmpset0 __tmp__._1;
        };
        var _x960:go.GoUInt64 = (0 : go.GoUInt64);
        var _x961:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x939, _x936, ((_x959 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x960 = @:tmpset0 __tmp__._0;
            _x961 = @:tmpset0 __tmp__._1;
        };
        var _x962:go.GoUInt64 = (0 : go.GoUInt64);
        var _x963:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x937, _x934, ((_x961 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x962 = @:tmpset0 __tmp__._0;
            _x963 = @:tmpset0 __tmp__._1;
        };
        var _x964:go.GoUInt64 = (0 : go.GoUInt64);
        var _x965:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x935, _x932, ((_x963 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x964 = @:tmpset0 __tmp__._0;
            _x965 = @:tmpset0 __tmp__._1;
        };
        var _x966 = ((((_x965 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x933 : go.GoUInt64) : go.GoUInt64);
        var _x968:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x912, _x948, (0i64 : go.GoUInt64));
            _x968 = @:tmpset0 __tmp__._1;
        };
        var _x969:go.GoUInt64 = (0 : go.GoUInt64);
        var _x970:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x914, _x950, ((_x968 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x969 = @:tmpset0 __tmp__._0;
            _x970 = @:tmpset0 __tmp__._1;
        };
        var _x971:go.GoUInt64 = (0 : go.GoUInt64);
        var _x972:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x916, _x952, ((_x970 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x971 = @:tmpset0 __tmp__._0;
            _x972 = @:tmpset0 __tmp__._1;
        };
        var _x973:go.GoUInt64 = (0 : go.GoUInt64);
        var _x974:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x918, _x954, ((_x972 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x973 = @:tmpset0 __tmp__._0;
            _x974 = @:tmpset0 __tmp__._1;
        };
        var _x975:go.GoUInt64 = (0 : go.GoUInt64);
        var _x976:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x920, _x956, ((_x974 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x975 = @:tmpset0 __tmp__._0;
            _x976 = @:tmpset0 __tmp__._1;
        };
        var _x977:go.GoUInt64 = (0 : go.GoUInt64);
        var _x978:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x922, _x958, ((_x976 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x977 = @:tmpset0 __tmp__._0;
            _x978 = @:tmpset0 __tmp__._1;
        };
        var _x979:go.GoUInt64 = (0 : go.GoUInt64);
        var _x980:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x924, _x960, ((_x978 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x979 = @:tmpset0 __tmp__._0;
            _x980 = @:tmpset0 __tmp__._1;
        };
        var _x981:go.GoUInt64 = (0 : go.GoUInt64);
        var _x982:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x926, _x962, ((_x980 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x981 = @:tmpset0 __tmp__._0;
            _x982 = @:tmpset0 __tmp__._1;
        };
        var _x983:go.GoUInt64 = (0 : go.GoUInt64);
        var _x984:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x928, _x964, ((_x982 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x983 = @:tmpset0 __tmp__._0;
            _x984 = @:tmpset0 __tmp__._1;
        };
        var _x985:go.GoUInt64 = (0 : go.GoUInt64);
        var _x986:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x930, _x966, ((_x984 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x985 = @:tmpset0 __tmp__._0;
            _x986 = @:tmpset0 __tmp__._1;
        };
        var _x987 = ((((_x986 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((_x931 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x988:go.GoUInt64 = (0 : go.GoUInt64);
        var _x989:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x969, (-1i64 : go.GoUInt64), (0i64 : go.GoUInt64));
            _x988 = @:tmpset0 __tmp__._0;
            _x989 = @:tmpset0 __tmp__._1;
        };
        var _x990:go.GoUInt64 = (0 : go.GoUInt64);
        var _x991:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x971, (-1i64 : go.GoUInt64), ((_x989 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x990 = @:tmpset0 __tmp__._0;
            _x991 = @:tmpset0 __tmp__._1;
        };
        var _x992:go.GoUInt64 = (0 : go.GoUInt64);
        var _x993:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x973, (-1i64 : go.GoUInt64), ((_x991 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x992 = @:tmpset0 __tmp__._0;
            _x993 = @:tmpset0 __tmp__._1;
        };
        var _x994:go.GoUInt64 = (0 : go.GoUInt64);
        var _x995:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x975, (-1i64 : go.GoUInt64), ((_x993 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x994 = @:tmpset0 __tmp__._0;
            _x995 = @:tmpset0 __tmp__._1;
        };
        var _x996:go.GoUInt64 = (0 : go.GoUInt64);
        var _x997:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x977, (-1i64 : go.GoUInt64), ((_x995 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x996 = @:tmpset0 __tmp__._0;
            _x997 = @:tmpset0 __tmp__._1;
        };
        var _x998:go.GoUInt64 = (0 : go.GoUInt64);
        var _x999:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x979, (-1i64 : go.GoUInt64), ((_x997 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x998 = @:tmpset0 __tmp__._0;
            _x999 = @:tmpset0 __tmp__._1;
        };
        var _x1000:go.GoUInt64 = (0 : go.GoUInt64);
        var _x1001:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x981, (-1i64 : go.GoUInt64), ((_x999 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x1000 = @:tmpset0 __tmp__._0;
            _x1001 = @:tmpset0 __tmp__._1;
        };
        var _x1002:go.GoUInt64 = (0 : go.GoUInt64);
        var _x1003:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x983, (-1i64 : go.GoUInt64), ((_x1001 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x1002 = @:tmpset0 __tmp__._0;
            _x1003 = @:tmpset0 __tmp__._1;
        };
        var _x1004:go.GoUInt64 = (0 : go.GoUInt64);
        var _x1005:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x985, (511i64 : go.GoUInt64), ((_x1003 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x1004 = @:tmpset0 __tmp__._0;
            _x1005 = @:tmpset0 __tmp__._1;
        };
        var _x1007:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x987, (0i64 : go.GoUInt64), ((_x1005 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x1007 = @:tmpset0 __tmp__._1;
        };
        var _x1008:go.GoUInt64 = (0 : go.GoUInt64), _x1008__pointer__ = go.Go.pointer(_x1008);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L1573"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x1008__pointer__, (_x1007 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x988, _x969);
        var _x1009:go.GoUInt64 = (0 : go.GoUInt64), _x1009__pointer__ = go.Go.pointer(_x1009);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L1575"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x1009__pointer__, (_x1007 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x990, _x971);
        var _x1010:go.GoUInt64 = (0 : go.GoUInt64), _x1010__pointer__ = go.Go.pointer(_x1010);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L1577"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x1010__pointer__, (_x1007 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x992, _x973);
        var _x1011:go.GoUInt64 = (0 : go.GoUInt64), _x1011__pointer__ = go.Go.pointer(_x1011);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L1579"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x1011__pointer__, (_x1007 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x994, _x975);
        var _x1012:go.GoUInt64 = (0 : go.GoUInt64), _x1012__pointer__ = go.Go.pointer(_x1012);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L1581"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x1012__pointer__, (_x1007 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x996, _x977);
        var _x1013:go.GoUInt64 = (0 : go.GoUInt64), _x1013__pointer__ = go.Go.pointer(_x1013);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L1583"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x1013__pointer__, (_x1007 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x998, _x979);
        var _x1014:go.GoUInt64 = (0 : go.GoUInt64), _x1014__pointer__ = go.Go.pointer(_x1014);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L1585"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x1014__pointer__, (_x1007 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x1000, _x981);
        var _x1015:go.GoUInt64 = (0 : go.GoUInt64), _x1015__pointer__ = go.Go.pointer(_x1015);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L1587"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x1015__pointer__, (_x1007 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x1002, _x983);
        var _x1016:go.GoUInt64 = (0 : go.GoUInt64), _x1016__pointer__ = go.Go.pointer(_x1016);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L1589"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x1016__pointer__, (_x1007 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x1004, _x985);
        _out1[(0 : go.GoInt)] = _x1008;
        _out1[(1 : go.GoInt)] = _x1009;
        _out1[(2 : go.GoInt)] = _x1010;
        _out1[(3 : go.GoInt)] = _x1011;
        _out1[(4 : go.GoInt)] = _x1012;
        _out1[(5 : go.GoInt)] = _x1013;
        _out1[(6 : go.GoInt)] = _x1014;
        _out1[(7 : go.GoInt)] = _x1015;
        _out1[(8 : go.GoInt)] = _x1016;
    }
