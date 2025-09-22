package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p256Mul(_out1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>, _arg1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>, _arg2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>):Void {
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
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x10, _x7, ((_x14 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x15 = @:tmpset0 __tmp__._0;
            _x16 = @:tmpset0 __tmp__._1;
        };
        var _x17:go.GoUInt64 = (0 : go.GoUInt64);
        var _x18:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x8, _x5, ((_x16 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x17 = @:tmpset0 __tmp__._0;
            _x18 = @:tmpset0 __tmp__._1;
        };
        var _x19 = ((((_x18 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) + _x6 : go.GoUInt64) : go.GoUInt64);
        var _x20:go.GoUInt64 = (0 : go.GoUInt64);
        var _x21:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x11, (-4294967295i64 : go.GoUInt64));
            _x21 = @:tmpset0 __tmp__._0;
            _x20 = @:tmpset0 __tmp__._1;
        };
        var _x22:go.GoUInt64 = (0 : go.GoUInt64);
        var _x23:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x11, (4294967295i64 : go.GoUInt64));
            _x23 = @:tmpset0 __tmp__._0;
            _x22 = @:tmpset0 __tmp__._1;
        };
        var _x24:go.GoUInt64 = (0 : go.GoUInt64);
        var _x25:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x11, (-1i64 : go.GoUInt64));
            _x25 = @:tmpset0 __tmp__._0;
            _x24 = @:tmpset0 __tmp__._1;
        };
        var _x26:go.GoUInt64 = (0 : go.GoUInt64);
        var _x27:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x25, _x22, (0i64 : go.GoUInt64));
            _x26 = @:tmpset0 __tmp__._0;
            _x27 = @:tmpset0 __tmp__._1;
        };
        var _x28 = ((((_x27 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) + _x23 : go.GoUInt64) : go.GoUInt64);
        var _x30:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x11, _x24, (0i64 : go.GoUInt64));
            _x30 = @:tmpset0 __tmp__._1;
        };
        var _x31:go.GoUInt64 = (0 : go.GoUInt64);
        var _x32:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x13, _x26, ((_x30 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x31 = @:tmpset0 __tmp__._0;
            _x32 = @:tmpset0 __tmp__._1;
        };
        var _x33:go.GoUInt64 = (0 : go.GoUInt64);
        var _x34:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x15, _x28, ((_x32 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x33 = @:tmpset0 __tmp__._0;
            _x34 = @:tmpset0 __tmp__._1;
        };
        var _x35:go.GoUInt64 = (0 : go.GoUInt64);
        var _x36:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x17, _x20, ((_x34 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x35 = @:tmpset0 __tmp__._0;
            _x36 = @:tmpset0 __tmp__._1;
        };
        var _x37:go.GoUInt64 = (0 : go.GoUInt64);
        var _x38:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x19, _x21, ((_x36 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x37 = @:tmpset0 __tmp__._0;
            _x38 = @:tmpset0 __tmp__._1;
        };
        var _x39:go.GoUInt64 = (0 : go.GoUInt64);
        var _x40:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(3 : go.GoInt)]);
            _x40 = @:tmpset0 __tmp__._0;
            _x39 = @:tmpset0 __tmp__._1;
        };
        var _x41:go.GoUInt64 = (0 : go.GoUInt64);
        var _x42:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(2 : go.GoInt)]);
            _x42 = @:tmpset0 __tmp__._0;
            _x41 = @:tmpset0 __tmp__._1;
        };
        var _x43:go.GoUInt64 = (0 : go.GoUInt64);
        var _x44:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(1 : go.GoInt)]);
            _x44 = @:tmpset0 __tmp__._0;
            _x43 = @:tmpset0 __tmp__._1;
        };
        var _x45:go.GoUInt64 = (0 : go.GoUInt64);
        var _x46:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, _arg2[(0 : go.GoInt)]);
            _x46 = @:tmpset0 __tmp__._0;
            _x45 = @:tmpset0 __tmp__._1;
        };
        var _x47:go.GoUInt64 = (0 : go.GoUInt64);
        var _x48:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x46, _x43, (0i64 : go.GoUInt64));
            _x47 = @:tmpset0 __tmp__._0;
            _x48 = @:tmpset0 __tmp__._1;
        };
        var _x49:go.GoUInt64 = (0 : go.GoUInt64);
        var _x50:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x44, _x41, ((_x48 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x49 = @:tmpset0 __tmp__._0;
            _x50 = @:tmpset0 __tmp__._1;
        };
        var _x51:go.GoUInt64 = (0 : go.GoUInt64);
        var _x52:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x42, _x39, ((_x50 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x51 = @:tmpset0 __tmp__._0;
            _x52 = @:tmpset0 __tmp__._1;
        };
        var _x53 = ((((_x52 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) + _x40 : go.GoUInt64) : go.GoUInt64);
        var _x54:go.GoUInt64 = (0 : go.GoUInt64);
        var _x55:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x31, _x45, (0i64 : go.GoUInt64));
            _x54 = @:tmpset0 __tmp__._0;
            _x55 = @:tmpset0 __tmp__._1;
        };
        var _x56:go.GoUInt64 = (0 : go.GoUInt64);
        var _x57:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x33, _x47, ((_x55 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x56 = @:tmpset0 __tmp__._0;
            _x57 = @:tmpset0 __tmp__._1;
        };
        var _x58:go.GoUInt64 = (0 : go.GoUInt64);
        var _x59:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x35, _x49, ((_x57 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x58 = @:tmpset0 __tmp__._0;
            _x59 = @:tmpset0 __tmp__._1;
        };
        var _x60:go.GoUInt64 = (0 : go.GoUInt64);
        var _x61:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x37, _x51, ((_x59 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x60 = @:tmpset0 __tmp__._0;
            _x61 = @:tmpset0 __tmp__._1;
        };
        var _x62:go.GoUInt64 = (0 : go.GoUInt64);
        var _x63:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64), _x53, ((_x61 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x62 = @:tmpset0 __tmp__._0;
            _x63 = @:tmpset0 __tmp__._1;
        };
        var _x64:go.GoUInt64 = (0 : go.GoUInt64);
        var _x65:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-4294967295i64 : go.GoUInt64));
            _x65 = @:tmpset0 __tmp__._0;
            _x64 = @:tmpset0 __tmp__._1;
        };
        var _x66:go.GoUInt64 = (0 : go.GoUInt64);
        var _x67:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (4294967295i64 : go.GoUInt64));
            _x67 = @:tmpset0 __tmp__._0;
            _x66 = @:tmpset0 __tmp__._1;
        };
        var _x68:go.GoUInt64 = (0 : go.GoUInt64);
        var _x69:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-1i64 : go.GoUInt64));
            _x69 = @:tmpset0 __tmp__._0;
            _x68 = @:tmpset0 __tmp__._1;
        };
        var _x70:go.GoUInt64 = (0 : go.GoUInt64);
        var _x71:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x69, _x66, (0i64 : go.GoUInt64));
            _x70 = @:tmpset0 __tmp__._0;
            _x71 = @:tmpset0 __tmp__._1;
        };
        var _x72 = ((((_x71 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) + _x67 : go.GoUInt64) : go.GoUInt64);
        var _x74:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x54, _x68, (0i64 : go.GoUInt64));
            _x74 = @:tmpset0 __tmp__._1;
        };
        var _x75:go.GoUInt64 = (0 : go.GoUInt64);
        var _x76:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x56, _x70, ((_x74 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x75 = @:tmpset0 __tmp__._0;
            _x76 = @:tmpset0 __tmp__._1;
        };
        var _x77:go.GoUInt64 = (0 : go.GoUInt64);
        var _x78:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x58, _x72, ((_x76 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x77 = @:tmpset0 __tmp__._0;
            _x78 = @:tmpset0 __tmp__._1;
        };
        var _x79:go.GoUInt64 = (0 : go.GoUInt64);
        var _x80:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x60, _x64, ((_x78 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x79 = @:tmpset0 __tmp__._0;
            _x80 = @:tmpset0 __tmp__._1;
        };
        var _x81:go.GoUInt64 = (0 : go.GoUInt64);
        var _x82:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x62, _x65, ((_x80 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x81 = @:tmpset0 __tmp__._0;
            _x82 = @:tmpset0 __tmp__._1;
        };
        var _x83 = ((((_x82 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) + ((_x63 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x84:go.GoUInt64 = (0 : go.GoUInt64);
        var _x85:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(3 : go.GoInt)]);
            _x85 = @:tmpset0 __tmp__._0;
            _x84 = @:tmpset0 __tmp__._1;
        };
        var _x86:go.GoUInt64 = (0 : go.GoUInt64);
        var _x87:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(2 : go.GoInt)]);
            _x87 = @:tmpset0 __tmp__._0;
            _x86 = @:tmpset0 __tmp__._1;
        };
        var _x88:go.GoUInt64 = (0 : go.GoUInt64);
        var _x89:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(1 : go.GoInt)]);
            _x89 = @:tmpset0 __tmp__._0;
            _x88 = @:tmpset0 __tmp__._1;
        };
        var _x90:go.GoUInt64 = (0 : go.GoUInt64);
        var _x91:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, _arg2[(0 : go.GoInt)]);
            _x91 = @:tmpset0 __tmp__._0;
            _x90 = @:tmpset0 __tmp__._1;
        };
        var _x92:go.GoUInt64 = (0 : go.GoUInt64);
        var _x93:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x91, _x88, (0i64 : go.GoUInt64));
            _x92 = @:tmpset0 __tmp__._0;
            _x93 = @:tmpset0 __tmp__._1;
        };
        var _x94:go.GoUInt64 = (0 : go.GoUInt64);
        var _x95:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x89, _x86, ((_x93 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x94 = @:tmpset0 __tmp__._0;
            _x95 = @:tmpset0 __tmp__._1;
        };
        var _x96:go.GoUInt64 = (0 : go.GoUInt64);
        var _x97:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x87, _x84, ((_x95 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x96 = @:tmpset0 __tmp__._0;
            _x97 = @:tmpset0 __tmp__._1;
        };
        var _x98 = ((((_x97 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) + _x85 : go.GoUInt64) : go.GoUInt64);
        var _x99:go.GoUInt64 = (0 : go.GoUInt64);
        var _x100:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x75, _x90, (0i64 : go.GoUInt64));
            _x99 = @:tmpset0 __tmp__._0;
            _x100 = @:tmpset0 __tmp__._1;
        };
        var _x101:go.GoUInt64 = (0 : go.GoUInt64);
        var _x102:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x77, _x92, ((_x100 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x101 = @:tmpset0 __tmp__._0;
            _x102 = @:tmpset0 __tmp__._1;
        };
        var _x103:go.GoUInt64 = (0 : go.GoUInt64);
        var _x104:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x79, _x94, ((_x102 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x103 = @:tmpset0 __tmp__._0;
            _x104 = @:tmpset0 __tmp__._1;
        };
        var _x105:go.GoUInt64 = (0 : go.GoUInt64);
        var _x106:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x81, _x96, ((_x104 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x105 = @:tmpset0 __tmp__._0;
            _x106 = @:tmpset0 __tmp__._1;
        };
        var _x107:go.GoUInt64 = (0 : go.GoUInt64);
        var _x108:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x83, _x98, ((_x106 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x107 = @:tmpset0 __tmp__._0;
            _x108 = @:tmpset0 __tmp__._1;
        };
        var _x109:go.GoUInt64 = (0 : go.GoUInt64);
        var _x110:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x99, (-4294967295i64 : go.GoUInt64));
            _x110 = @:tmpset0 __tmp__._0;
            _x109 = @:tmpset0 __tmp__._1;
        };
        var _x111:go.GoUInt64 = (0 : go.GoUInt64);
        var _x112:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x99, (4294967295i64 : go.GoUInt64));
            _x112 = @:tmpset0 __tmp__._0;
            _x111 = @:tmpset0 __tmp__._1;
        };
        var _x113:go.GoUInt64 = (0 : go.GoUInt64);
        var _x114:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x99, (-1i64 : go.GoUInt64));
            _x114 = @:tmpset0 __tmp__._0;
            _x113 = @:tmpset0 __tmp__._1;
        };
        var _x115:go.GoUInt64 = (0 : go.GoUInt64);
        var _x116:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x114, _x111, (0i64 : go.GoUInt64));
            _x115 = @:tmpset0 __tmp__._0;
            _x116 = @:tmpset0 __tmp__._1;
        };
        var _x117 = ((((_x116 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) + _x112 : go.GoUInt64) : go.GoUInt64);
        var _x119:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x99, _x113, (0i64 : go.GoUInt64));
            _x119 = @:tmpset0 __tmp__._1;
        };
        var _x120:go.GoUInt64 = (0 : go.GoUInt64);
        var _x121:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x101, _x115, ((_x119 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x120 = @:tmpset0 __tmp__._0;
            _x121 = @:tmpset0 __tmp__._1;
        };
        var _x122:go.GoUInt64 = (0 : go.GoUInt64);
        var _x123:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x103, _x117, ((_x121 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x122 = @:tmpset0 __tmp__._0;
            _x123 = @:tmpset0 __tmp__._1;
        };
        var _x124:go.GoUInt64 = (0 : go.GoUInt64);
        var _x125:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x105, _x109, ((_x123 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x124 = @:tmpset0 __tmp__._0;
            _x125 = @:tmpset0 __tmp__._1;
        };
        var _x126:go.GoUInt64 = (0 : go.GoUInt64);
        var _x127:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x107, _x110, ((_x125 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x126 = @:tmpset0 __tmp__._0;
            _x127 = @:tmpset0 __tmp__._1;
        };
        var _x128 = ((((_x127 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) + ((_x108 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x129:go.GoUInt64 = (0 : go.GoUInt64);
        var _x130:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(3 : go.GoInt)]);
            _x130 = @:tmpset0 __tmp__._0;
            _x129 = @:tmpset0 __tmp__._1;
        };
        var _x131:go.GoUInt64 = (0 : go.GoUInt64);
        var _x132:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(2 : go.GoInt)]);
            _x132 = @:tmpset0 __tmp__._0;
            _x131 = @:tmpset0 __tmp__._1;
        };
        var _x133:go.GoUInt64 = (0 : go.GoUInt64);
        var _x134:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(1 : go.GoInt)]);
            _x134 = @:tmpset0 __tmp__._0;
            _x133 = @:tmpset0 __tmp__._1;
        };
        var _x135:go.GoUInt64 = (0 : go.GoUInt64);
        var _x136:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x3, _arg2[(0 : go.GoInt)]);
            _x136 = @:tmpset0 __tmp__._0;
            _x135 = @:tmpset0 __tmp__._1;
        };
        var _x137:go.GoUInt64 = (0 : go.GoUInt64);
        var _x138:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x136, _x133, (0i64 : go.GoUInt64));
            _x137 = @:tmpset0 __tmp__._0;
            _x138 = @:tmpset0 __tmp__._1;
        };
        var _x139:go.GoUInt64 = (0 : go.GoUInt64);
        var _x140:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x134, _x131, ((_x138 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x139 = @:tmpset0 __tmp__._0;
            _x140 = @:tmpset0 __tmp__._1;
        };
        var _x141:go.GoUInt64 = (0 : go.GoUInt64);
        var _x142:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x132, _x129, ((_x140 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x141 = @:tmpset0 __tmp__._0;
            _x142 = @:tmpset0 __tmp__._1;
        };
        var _x143 = ((((_x142 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) + _x130 : go.GoUInt64) : go.GoUInt64);
        var _x144:go.GoUInt64 = (0 : go.GoUInt64);
        var _x145:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x120, _x135, (0i64 : go.GoUInt64));
            _x144 = @:tmpset0 __tmp__._0;
            _x145 = @:tmpset0 __tmp__._1;
        };
        var _x146:go.GoUInt64 = (0 : go.GoUInt64);
        var _x147:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x122, _x137, ((_x145 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x146 = @:tmpset0 __tmp__._0;
            _x147 = @:tmpset0 __tmp__._1;
        };
        var _x148:go.GoUInt64 = (0 : go.GoUInt64);
        var _x149:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x124, _x139, ((_x147 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x148 = @:tmpset0 __tmp__._0;
            _x149 = @:tmpset0 __tmp__._1;
        };
        var _x150:go.GoUInt64 = (0 : go.GoUInt64);
        var _x151:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x126, _x141, ((_x149 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x150 = @:tmpset0 __tmp__._0;
            _x151 = @:tmpset0 __tmp__._1;
        };
        var _x152:go.GoUInt64 = (0 : go.GoUInt64);
        var _x153:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x128, _x143, ((_x151 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x152 = @:tmpset0 __tmp__._0;
            _x153 = @:tmpset0 __tmp__._1;
        };
        var _x154:go.GoUInt64 = (0 : go.GoUInt64);
        var _x155:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x144, (-4294967295i64 : go.GoUInt64));
            _x155 = @:tmpset0 __tmp__._0;
            _x154 = @:tmpset0 __tmp__._1;
        };
        var _x156:go.GoUInt64 = (0 : go.GoUInt64);
        var _x157:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x144, (4294967295i64 : go.GoUInt64));
            _x157 = @:tmpset0 __tmp__._0;
            _x156 = @:tmpset0 __tmp__._1;
        };
        var _x158:go.GoUInt64 = (0 : go.GoUInt64);
        var _x159:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x144, (-1i64 : go.GoUInt64));
            _x159 = @:tmpset0 __tmp__._0;
            _x158 = @:tmpset0 __tmp__._1;
        };
        var _x160:go.GoUInt64 = (0 : go.GoUInt64);
        var _x161:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x159, _x156, (0i64 : go.GoUInt64));
            _x160 = @:tmpset0 __tmp__._0;
            _x161 = @:tmpset0 __tmp__._1;
        };
        var _x162 = ((((_x161 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) + _x157 : go.GoUInt64) : go.GoUInt64);
        var _x164:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x144, _x158, (0i64 : go.GoUInt64));
            _x164 = @:tmpset0 __tmp__._1;
        };
        var _x165:go.GoUInt64 = (0 : go.GoUInt64);
        var _x166:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x146, _x160, ((_x164 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x165 = @:tmpset0 __tmp__._0;
            _x166 = @:tmpset0 __tmp__._1;
        };
        var _x167:go.GoUInt64 = (0 : go.GoUInt64);
        var _x168:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x148, _x162, ((_x166 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x167 = @:tmpset0 __tmp__._0;
            _x168 = @:tmpset0 __tmp__._1;
        };
        var _x169:go.GoUInt64 = (0 : go.GoUInt64);
        var _x170:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x150, _x154, ((_x168 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x169 = @:tmpset0 __tmp__._0;
            _x170 = @:tmpset0 __tmp__._1;
        };
        var _x171:go.GoUInt64 = (0 : go.GoUInt64);
        var _x172:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x152, _x155, ((_x170 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x171 = @:tmpset0 __tmp__._0;
            _x172 = @:tmpset0 __tmp__._1;
        };
        var _x173 = ((((_x172 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) + ((_x153 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _x174:go.GoUInt64 = (0 : go.GoUInt64);
        var _x175:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x165, (-1i64 : go.GoUInt64), (0i64 : go.GoUInt64));
            _x174 = @:tmpset0 __tmp__._0;
            _x175 = @:tmpset0 __tmp__._1;
        };
        var _x176:go.GoUInt64 = (0 : go.GoUInt64);
        var _x177:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x167, (4294967295i64 : go.GoUInt64), ((_x175 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x176 = @:tmpset0 __tmp__._0;
            _x177 = @:tmpset0 __tmp__._1;
        };
        var _x178:go.GoUInt64 = (0 : go.GoUInt64);
        var _x179:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x169, (0i64 : go.GoUInt64), ((_x177 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x178 = @:tmpset0 __tmp__._0;
            _x179 = @:tmpset0 __tmp__._1;
        };
        var _x180:go.GoUInt64 = (0 : go.GoUInt64);
        var _x181:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x171, (-4294967295i64 : go.GoUInt64), ((_x179 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x180 = @:tmpset0 __tmp__._0;
            _x181 = @:tmpset0 __tmp__._1;
        };
        var _x183:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x173, (0i64 : go.GoUInt64), ((_x181 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1) : go.GoUInt64));
            _x183 = @:tmpset0 __tmp__._1;
        };
        var _x184:go.GoUInt64 = (0 : go.GoUInt64), _x184__pointer__ = go.Go.pointer(_x184);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_fiat64.go#L352"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256cmovznzu64._p256CmovznzU64(_x184__pointer__, (_x183 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1), _x174, _x165);
        var _x185:go.GoUInt64 = (0 : go.GoUInt64), _x185__pointer__ = go.Go.pointer(_x185);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_fiat64.go#L354"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256cmovznzu64._p256CmovznzU64(_x185__pointer__, (_x183 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1), _x176, _x167);
        var _x186:go.GoUInt64 = (0 : go.GoUInt64), _x186__pointer__ = go.Go.pointer(_x186);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_fiat64.go#L356"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256cmovznzu64._p256CmovznzU64(_x186__pointer__, (_x183 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1), _x178, _x169);
        var _x187:go.GoUInt64 = (0 : go.GoUInt64), _x187__pointer__ = go.Go.pointer(_x187);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_fiat64.go#L358"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256cmovznzu64._p256CmovznzU64(_x187__pointer__, (_x183 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1), _x180, _x171);
        _out1[(0 : go.GoInt)] = _x184;
        _out1[(1 : go.GoInt)] = _x185;
        _out1[(2 : go.GoInt)] = _x186;
        _out1[(3 : go.GoInt)] = _x187;
    }
