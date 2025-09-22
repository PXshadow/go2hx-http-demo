package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p521ToMontgomery(_out1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>, _arg1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521nonmontgomerydomainfieldelement.T_p521NonMontgomeryDomainFieldElement>):Void {
        var _x1:go.GoUInt64 = (0 : go.GoUInt64);
        var _x2:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_arg1[(0 : go.GoInt)], (70368744177664i64 : go.GoUInt64));
            _x2 = @:tmpset0 __tmp__._0;
            _x1 = @:tmpset0 __tmp__._1;
        };
        var _x3:go.GoUInt64 = (0 : go.GoUInt64);
        var _x4:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_arg1[(1 : go.GoInt)], (70368744177664i64 : go.GoUInt64));
            _x4 = @:tmpset0 __tmp__._0;
            _x3 = @:tmpset0 __tmp__._1;
        };
        var _x5:go.GoUInt64 = (0 : go.GoUInt64);
        var _x6:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x2, _x3, (0i64 : go.GoUInt64));
            _x5 = @:tmpset0 __tmp__._0;
            _x6 = @:tmpset0 __tmp__._1;
        };
        var _x7:go.GoUInt64 = (0 : go.GoUInt64);
        var _x8:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (511i64 : go.GoUInt64));
            _x8 = @:tmpset0 __tmp__._0;
            _x7 = @:tmpset0 __tmp__._1;
        };
        var _x9:go.GoUInt64 = (0 : go.GoUInt64);
        var _x10:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x10 = @:tmpset0 __tmp__._0;
            _x9 = @:tmpset0 __tmp__._1;
        };
        var _x11:go.GoUInt64 = (0 : go.GoUInt64);
        var _x12:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x12 = @:tmpset0 __tmp__._0;
            _x11 = @:tmpset0 __tmp__._1;
        };
        var _x13:go.GoUInt64 = (0 : go.GoUInt64);
        var _x14:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x14 = @:tmpset0 __tmp__._0;
            _x13 = @:tmpset0 __tmp__._1;
        };
        var _x15:go.GoUInt64 = (0 : go.GoUInt64);
        var _x16:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x16 = @:tmpset0 __tmp__._0;
            _x15 = @:tmpset0 __tmp__._1;
        };
        var _x17:go.GoUInt64 = (0 : go.GoUInt64);
        var _x18:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x18 = @:tmpset0 __tmp__._0;
            _x17 = @:tmpset0 __tmp__._1;
        };
        var _x19:go.GoUInt64 = (0 : go.GoUInt64);
        var _x20:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x20 = @:tmpset0 __tmp__._0;
            _x19 = @:tmpset0 __tmp__._1;
        };
        var _x21:go.GoUInt64 = (0 : go.GoUInt64);
        var _x22:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x22 = @:tmpset0 __tmp__._0;
            _x21 = @:tmpset0 __tmp__._1;
        };
        var _x23:go.GoUInt64 = (0 : go.GoUInt64);
        var _x24:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x24 = @:tmpset0 __tmp__._0;
            _x23 = @:tmpset0 __tmp__._1;
        };
        var _x25:go.GoUInt64 = (0 : go.GoUInt64);
        var _x26:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x24, _x21, (0i64 : go.GoUInt64));
            _x25 = @:tmpset0 __tmp__._0;
            _x26 = @:tmpset0 __tmp__._1;
        };
        var _x27:go.GoUInt64 = (0 : go.GoUInt64);
        var _x28:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x22, _x19, ((_x26 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x27 = @:tmpset0 __tmp__._0;
            _x28 = @:tmpset0 __tmp__._1;
        };
        var _x29:go.GoUInt64 = (0 : go.GoUInt64);
        var _x30:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x20, _x17, ((_x28 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x29 = @:tmpset0 __tmp__._0;
            _x30 = @:tmpset0 __tmp__._1;
        };
        var _x31:go.GoUInt64 = (0 : go.GoUInt64);
        var _x32:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x18, _x15, ((_x30 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x31 = @:tmpset0 __tmp__._0;
            _x32 = @:tmpset0 __tmp__._1;
        };
        var _x33:go.GoUInt64 = (0 : go.GoUInt64);
        var _x34:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x16, _x13, ((_x32 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x33 = @:tmpset0 __tmp__._0;
            _x34 = @:tmpset0 __tmp__._1;
        };
        var _x35:go.GoUInt64 = (0 : go.GoUInt64);
        var _x36:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x14, _x11, ((_x34 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x35 = @:tmpset0 __tmp__._0;
            _x36 = @:tmpset0 __tmp__._1;
        };
        var _x37:go.GoUInt64 = (0 : go.GoUInt64);
        var _x38:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x12, _x9, ((_x36 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x37 = @:tmpset0 __tmp__._0;
            _x38 = @:tmpset0 __tmp__._1;
        };
        var _x39:go.GoUInt64 = (0 : go.GoUInt64);
        var _x40:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x10, _x7, ((_x38 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x39 = @:tmpset0 __tmp__._0;
            _x40 = @:tmpset0 __tmp__._1;
        };
        var _x42:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x1, _x23, (0i64 : go.GoUInt64));
            _x42 = @:tmpset0 __tmp__._1;
        };
        var _x43:go.GoUInt64 = (0 : go.GoUInt64);
        var _x44:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x5, _x25, ((_x42 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x43 = @:tmpset0 __tmp__._0;
            _x44 = @:tmpset0 __tmp__._1;
        };
        var _x45:go.GoUInt64 = (0 : go.GoUInt64);
        var _x46:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x6 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x4 : go.GoUInt64)), _x27, ((_x44 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x45 = @:tmpset0 __tmp__._0;
            _x46 = @:tmpset0 __tmp__._1;
        };
        var _x47:go.GoUInt64 = (0 : go.GoUInt64);
        var _x48:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x29, ((_x46 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x47 = @:tmpset0 __tmp__._0;
            _x48 = @:tmpset0 __tmp__._1;
        };
        var _x49:go.GoUInt64 = (0 : go.GoUInt64);
        var _x50:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x31, ((_x48 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x49 = @:tmpset0 __tmp__._0;
            _x50 = @:tmpset0 __tmp__._1;
        };
        var _x51:go.GoUInt64 = (0 : go.GoUInt64);
        var _x52:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x33, ((_x50 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x51 = @:tmpset0 __tmp__._0;
            _x52 = @:tmpset0 __tmp__._1;
        };
        var _x53:go.GoUInt64 = (0 : go.GoUInt64);
        var _x54:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x35, ((_x52 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x53 = @:tmpset0 __tmp__._0;
            _x54 = @:tmpset0 __tmp__._1;
        };
        var _x55:go.GoUInt64 = (0 : go.GoUInt64);
        var _x56:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x37, ((_x54 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x55 = @:tmpset0 __tmp__._0;
            _x56 = @:tmpset0 __tmp__._1;
        };
        var _x57:go.GoUInt64 = (0 : go.GoUInt64);
        var _x58:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x39, ((_x56 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x57 = @:tmpset0 __tmp__._0;
            _x58 = @:tmpset0 __tmp__._1;
        };
        var _x59:go.GoUInt64 = (0 : go.GoUInt64);
        var _x60:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_arg1[(2 : go.GoInt)], (70368744177664i64 : go.GoUInt64));
            _x60 = @:tmpset0 __tmp__._0;
            _x59 = @:tmpset0 __tmp__._1;
        };
        var _x61:go.GoUInt64 = (0 : go.GoUInt64);
        var _x62:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x45, _x59, (0i64 : go.GoUInt64));
            _x61 = @:tmpset0 __tmp__._0;
            _x62 = @:tmpset0 __tmp__._1;
        };
        var _x63:go.GoUInt64 = (0 : go.GoUInt64);
        var _x64:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x47, _x60, ((_x62 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x63 = @:tmpset0 __tmp__._0;
            _x64 = @:tmpset0 __tmp__._1;
        };
        var _x65:go.GoUInt64 = (0 : go.GoUInt64);
        var _x66:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x49, (0i64 : go.GoUInt64), ((_x64 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x65 = @:tmpset0 __tmp__._0;
            _x66 = @:tmpset0 __tmp__._1;
        };
        var _x67:go.GoUInt64 = (0 : go.GoUInt64);
        var _x68:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x51, (0i64 : go.GoUInt64), ((_x66 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x67 = @:tmpset0 __tmp__._0;
            _x68 = @:tmpset0 __tmp__._1;
        };
        var _x69:go.GoUInt64 = (0 : go.GoUInt64);
        var _x70:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x53, (0i64 : go.GoUInt64), ((_x68 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x69 = @:tmpset0 __tmp__._0;
            _x70 = @:tmpset0 __tmp__._1;
        };
        var _x71:go.GoUInt64 = (0 : go.GoUInt64);
        var _x72:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x55, (0i64 : go.GoUInt64), ((_x70 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x71 = @:tmpset0 __tmp__._0;
            _x72 = @:tmpset0 __tmp__._1;
        };
        var _x73:go.GoUInt64 = (0 : go.GoUInt64);
        var _x74:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x57, (0i64 : go.GoUInt64), ((_x72 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x73 = @:tmpset0 __tmp__._0;
            _x74 = @:tmpset0 __tmp__._1;
        };
        var _x75:go.GoUInt64 = (0 : go.GoUInt64);
        var _x76:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x43, (511i64 : go.GoUInt64));
            _x76 = @:tmpset0 __tmp__._0;
            _x75 = @:tmpset0 __tmp__._1;
        };
        var _x77:go.GoUInt64 = (0 : go.GoUInt64);
        var _x78:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x43, (-1i64 : go.GoUInt64));
            _x78 = @:tmpset0 __tmp__._0;
            _x77 = @:tmpset0 __tmp__._1;
        };
        var _x79:go.GoUInt64 = (0 : go.GoUInt64);
        var _x80:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x43, (-1i64 : go.GoUInt64));
            _x80 = @:tmpset0 __tmp__._0;
            _x79 = @:tmpset0 __tmp__._1;
        };
        var _x81:go.GoUInt64 = (0 : go.GoUInt64);
        var _x82:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x43, (-1i64 : go.GoUInt64));
            _x82 = @:tmpset0 __tmp__._0;
            _x81 = @:tmpset0 __tmp__._1;
        };
        var _x83:go.GoUInt64 = (0 : go.GoUInt64);
        var _x84:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x43, (-1i64 : go.GoUInt64));
            _x84 = @:tmpset0 __tmp__._0;
            _x83 = @:tmpset0 __tmp__._1;
        };
        var _x85:go.GoUInt64 = (0 : go.GoUInt64);
        var _x86:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x43, (-1i64 : go.GoUInt64));
            _x86 = @:tmpset0 __tmp__._0;
            _x85 = @:tmpset0 __tmp__._1;
        };
        var _x87:go.GoUInt64 = (0 : go.GoUInt64);
        var _x88:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x43, (-1i64 : go.GoUInt64));
            _x88 = @:tmpset0 __tmp__._0;
            _x87 = @:tmpset0 __tmp__._1;
        };
        var _x89:go.GoUInt64 = (0 : go.GoUInt64);
        var _x90:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x43, (-1i64 : go.GoUInt64));
            _x90 = @:tmpset0 __tmp__._0;
            _x89 = @:tmpset0 __tmp__._1;
        };
        var _x91:go.GoUInt64 = (0 : go.GoUInt64);
        var _x92:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x43, (-1i64 : go.GoUInt64));
            _x92 = @:tmpset0 __tmp__._0;
            _x91 = @:tmpset0 __tmp__._1;
        };
        var _x93:go.GoUInt64 = (0 : go.GoUInt64);
        var _x94:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x92, _x89, (0i64 : go.GoUInt64));
            _x93 = @:tmpset0 __tmp__._0;
            _x94 = @:tmpset0 __tmp__._1;
        };
        var _x95:go.GoUInt64 = (0 : go.GoUInt64);
        var _x96:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x90, _x87, ((_x94 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x95 = @:tmpset0 __tmp__._0;
            _x96 = @:tmpset0 __tmp__._1;
        };
        var _x97:go.GoUInt64 = (0 : go.GoUInt64);
        var _x98:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x88, _x85, ((_x96 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x97 = @:tmpset0 __tmp__._0;
            _x98 = @:tmpset0 __tmp__._1;
        };
        var _x99:go.GoUInt64 = (0 : go.GoUInt64);
        var _x100:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x86, _x83, ((_x98 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x99 = @:tmpset0 __tmp__._0;
            _x100 = @:tmpset0 __tmp__._1;
        };
        var _x101:go.GoUInt64 = (0 : go.GoUInt64);
        var _x102:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x84, _x81, ((_x100 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x101 = @:tmpset0 __tmp__._0;
            _x102 = @:tmpset0 __tmp__._1;
        };
        var _x103:go.GoUInt64 = (0 : go.GoUInt64);
        var _x104:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x82, _x79, ((_x102 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x103 = @:tmpset0 __tmp__._0;
            _x104 = @:tmpset0 __tmp__._1;
        };
        var _x105:go.GoUInt64 = (0 : go.GoUInt64);
        var _x106:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x80, _x77, ((_x104 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x105 = @:tmpset0 __tmp__._0;
            _x106 = @:tmpset0 __tmp__._1;
        };
        var _x107:go.GoUInt64 = (0 : go.GoUInt64);
        var _x108:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x78, _x75, ((_x106 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x107 = @:tmpset0 __tmp__._0;
            _x108 = @:tmpset0 __tmp__._1;
        };
        var _x110:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x43, _x91, (0i64 : go.GoUInt64));
            _x110 = @:tmpset0 __tmp__._1;
        };
        var _x111:go.GoUInt64 = (0 : go.GoUInt64);
        var _x112:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x61, _x93, ((_x110 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x111 = @:tmpset0 __tmp__._0;
            _x112 = @:tmpset0 __tmp__._1;
        };
        var _x113:go.GoUInt64 = (0 : go.GoUInt64);
        var _x114:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x63, _x95, ((_x112 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x113 = @:tmpset0 __tmp__._0;
            _x114 = @:tmpset0 __tmp__._1;
        };
        var _x115:go.GoUInt64 = (0 : go.GoUInt64);
        var _x116:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x65, _x97, ((_x114 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x115 = @:tmpset0 __tmp__._0;
            _x116 = @:tmpset0 __tmp__._1;
        };
        var _x117:go.GoUInt64 = (0 : go.GoUInt64);
        var _x118:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x67, _x99, ((_x116 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x117 = @:tmpset0 __tmp__._0;
            _x118 = @:tmpset0 __tmp__._1;
        };
        var _x119:go.GoUInt64 = (0 : go.GoUInt64);
        var _x120:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x69, _x101, ((_x118 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x119 = @:tmpset0 __tmp__._0;
            _x120 = @:tmpset0 __tmp__._1;
        };
        var _x121:go.GoUInt64 = (0 : go.GoUInt64);
        var _x122:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x71, _x103, ((_x120 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x121 = @:tmpset0 __tmp__._0;
            _x122 = @:tmpset0 __tmp__._1;
        };
        var _x123:go.GoUInt64 = (0 : go.GoUInt64);
        var _x124:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x73, _x105, ((_x122 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x123 = @:tmpset0 __tmp__._0;
            _x124 = @:tmpset0 __tmp__._1;
        };
        var _x125:go.GoUInt64 = (0 : go.GoUInt64);
        var _x126:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x74 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x58 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x40 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x8 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x107, ((_x124 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x125 = @:tmpset0 __tmp__._0;
            _x126 = @:tmpset0 __tmp__._1;
        };
        var _x127:go.GoUInt64 = (0 : go.GoUInt64);
        var _x128:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_arg1[(3 : go.GoInt)], (70368744177664i64 : go.GoUInt64));
            _x128 = @:tmpset0 __tmp__._0;
            _x127 = @:tmpset0 __tmp__._1;
        };
        var _x129:go.GoUInt64 = (0 : go.GoUInt64);
        var _x130:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x113, _x127, (0i64 : go.GoUInt64));
            _x129 = @:tmpset0 __tmp__._0;
            _x130 = @:tmpset0 __tmp__._1;
        };
        var _x131:go.GoUInt64 = (0 : go.GoUInt64);
        var _x132:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x115, _x128, ((_x130 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x131 = @:tmpset0 __tmp__._0;
            _x132 = @:tmpset0 __tmp__._1;
        };
        var _x133:go.GoUInt64 = (0 : go.GoUInt64);
        var _x134:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x117, (0i64 : go.GoUInt64), ((_x132 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x133 = @:tmpset0 __tmp__._0;
            _x134 = @:tmpset0 __tmp__._1;
        };
        var _x135:go.GoUInt64 = (0 : go.GoUInt64);
        var _x136:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x119, (0i64 : go.GoUInt64), ((_x134 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x135 = @:tmpset0 __tmp__._0;
            _x136 = @:tmpset0 __tmp__._1;
        };
        var _x137:go.GoUInt64 = (0 : go.GoUInt64);
        var _x138:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x121, (0i64 : go.GoUInt64), ((_x136 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x137 = @:tmpset0 __tmp__._0;
            _x138 = @:tmpset0 __tmp__._1;
        };
        var _x139:go.GoUInt64 = (0 : go.GoUInt64);
        var _x140:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x123, (0i64 : go.GoUInt64), ((_x138 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x139 = @:tmpset0 __tmp__._0;
            _x140 = @:tmpset0 __tmp__._1;
        };
        var _x141:go.GoUInt64 = (0 : go.GoUInt64);
        var _x142:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x125, (0i64 : go.GoUInt64), ((_x140 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x141 = @:tmpset0 __tmp__._0;
            _x142 = @:tmpset0 __tmp__._1;
        };
        var _x143:go.GoUInt64 = (0 : go.GoUInt64);
        var _x144:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x111, (511i64 : go.GoUInt64));
            _x144 = @:tmpset0 __tmp__._0;
            _x143 = @:tmpset0 __tmp__._1;
        };
        var _x145:go.GoUInt64 = (0 : go.GoUInt64);
        var _x146:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x111, (-1i64 : go.GoUInt64));
            _x146 = @:tmpset0 __tmp__._0;
            _x145 = @:tmpset0 __tmp__._1;
        };
        var _x147:go.GoUInt64 = (0 : go.GoUInt64);
        var _x148:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x111, (-1i64 : go.GoUInt64));
            _x148 = @:tmpset0 __tmp__._0;
            _x147 = @:tmpset0 __tmp__._1;
        };
        var _x149:go.GoUInt64 = (0 : go.GoUInt64);
        var _x150:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x111, (-1i64 : go.GoUInt64));
            _x150 = @:tmpset0 __tmp__._0;
            _x149 = @:tmpset0 __tmp__._1;
        };
        var _x151:go.GoUInt64 = (0 : go.GoUInt64);
        var _x152:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x111, (-1i64 : go.GoUInt64));
            _x152 = @:tmpset0 __tmp__._0;
            _x151 = @:tmpset0 __tmp__._1;
        };
        var _x153:go.GoUInt64 = (0 : go.GoUInt64);
        var _x154:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x111, (-1i64 : go.GoUInt64));
            _x154 = @:tmpset0 __tmp__._0;
            _x153 = @:tmpset0 __tmp__._1;
        };
        var _x155:go.GoUInt64 = (0 : go.GoUInt64);
        var _x156:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x111, (-1i64 : go.GoUInt64));
            _x156 = @:tmpset0 __tmp__._0;
            _x155 = @:tmpset0 __tmp__._1;
        };
        var _x157:go.GoUInt64 = (0 : go.GoUInt64);
        var _x158:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x111, (-1i64 : go.GoUInt64));
            _x158 = @:tmpset0 __tmp__._0;
            _x157 = @:tmpset0 __tmp__._1;
        };
        var _x159:go.GoUInt64 = (0 : go.GoUInt64);
        var _x160:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x111, (-1i64 : go.GoUInt64));
            _x160 = @:tmpset0 __tmp__._0;
            _x159 = @:tmpset0 __tmp__._1;
        };
        var _x161:go.GoUInt64 = (0 : go.GoUInt64);
        var _x162:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x160, _x157, (0i64 : go.GoUInt64));
            _x161 = @:tmpset0 __tmp__._0;
            _x162 = @:tmpset0 __tmp__._1;
        };
        var _x163:go.GoUInt64 = (0 : go.GoUInt64);
        var _x164:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x158, _x155, ((_x162 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x163 = @:tmpset0 __tmp__._0;
            _x164 = @:tmpset0 __tmp__._1;
        };
        var _x165:go.GoUInt64 = (0 : go.GoUInt64);
        var _x166:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x156, _x153, ((_x164 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x165 = @:tmpset0 __tmp__._0;
            _x166 = @:tmpset0 __tmp__._1;
        };
        var _x167:go.GoUInt64 = (0 : go.GoUInt64);
        var _x168:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x154, _x151, ((_x166 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x167 = @:tmpset0 __tmp__._0;
            _x168 = @:tmpset0 __tmp__._1;
        };
        var _x169:go.GoUInt64 = (0 : go.GoUInt64);
        var _x170:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x152, _x149, ((_x168 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x169 = @:tmpset0 __tmp__._0;
            _x170 = @:tmpset0 __tmp__._1;
        };
        var _x171:go.GoUInt64 = (0 : go.GoUInt64);
        var _x172:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x150, _x147, ((_x170 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x171 = @:tmpset0 __tmp__._0;
            _x172 = @:tmpset0 __tmp__._1;
        };
        var _x173:go.GoUInt64 = (0 : go.GoUInt64);
        var _x174:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x148, _x145, ((_x172 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x173 = @:tmpset0 __tmp__._0;
            _x174 = @:tmpset0 __tmp__._1;
        };
        var _x175:go.GoUInt64 = (0 : go.GoUInt64);
        var _x176:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x146, _x143, ((_x174 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x175 = @:tmpset0 __tmp__._0;
            _x176 = @:tmpset0 __tmp__._1;
        };
        var _x178:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x111, _x159, (0i64 : go.GoUInt64));
            _x178 = @:tmpset0 __tmp__._1;
        };
        var _x179:go.GoUInt64 = (0 : go.GoUInt64);
        var _x180:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x129, _x161, ((_x178 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x179 = @:tmpset0 __tmp__._0;
            _x180 = @:tmpset0 __tmp__._1;
        };
        var _x181:go.GoUInt64 = (0 : go.GoUInt64);
        var _x182:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x131, _x163, ((_x180 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x181 = @:tmpset0 __tmp__._0;
            _x182 = @:tmpset0 __tmp__._1;
        };
        var _x183:go.GoUInt64 = (0 : go.GoUInt64);
        var _x184:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x133, _x165, ((_x182 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x183 = @:tmpset0 __tmp__._0;
            _x184 = @:tmpset0 __tmp__._1;
        };
        var _x185:go.GoUInt64 = (0 : go.GoUInt64);
        var _x186:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x135, _x167, ((_x184 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x185 = @:tmpset0 __tmp__._0;
            _x186 = @:tmpset0 __tmp__._1;
        };
        var _x187:go.GoUInt64 = (0 : go.GoUInt64);
        var _x188:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x137, _x169, ((_x186 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x187 = @:tmpset0 __tmp__._0;
            _x188 = @:tmpset0 __tmp__._1;
        };
        var _x189:go.GoUInt64 = (0 : go.GoUInt64);
        var _x190:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x139, _x171, ((_x188 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x189 = @:tmpset0 __tmp__._0;
            _x190 = @:tmpset0 __tmp__._1;
        };
        var _x191:go.GoUInt64 = (0 : go.GoUInt64);
        var _x192:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x141, _x173, ((_x190 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x191 = @:tmpset0 __tmp__._0;
            _x192 = @:tmpset0 __tmp__._1;
        };
        var _x193:go.GoUInt64 = (0 : go.GoUInt64);
        var _x194:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x142 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x126 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x108 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x76 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x175, ((_x192 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x193 = @:tmpset0 __tmp__._0;
            _x194 = @:tmpset0 __tmp__._1;
        };
        var _x195:go.GoUInt64 = (0 : go.GoUInt64);
        var _x196:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_arg1[(4 : go.GoInt)], (70368744177664i64 : go.GoUInt64));
            _x196 = @:tmpset0 __tmp__._0;
            _x195 = @:tmpset0 __tmp__._1;
        };
        var _x197:go.GoUInt64 = (0 : go.GoUInt64);
        var _x198:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x181, _x195, (0i64 : go.GoUInt64));
            _x197 = @:tmpset0 __tmp__._0;
            _x198 = @:tmpset0 __tmp__._1;
        };
        var _x199:go.GoUInt64 = (0 : go.GoUInt64);
        var _x200:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x183, _x196, ((_x198 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x199 = @:tmpset0 __tmp__._0;
            _x200 = @:tmpset0 __tmp__._1;
        };
        var _x201:go.GoUInt64 = (0 : go.GoUInt64);
        var _x202:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x185, (0i64 : go.GoUInt64), ((_x200 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x201 = @:tmpset0 __tmp__._0;
            _x202 = @:tmpset0 __tmp__._1;
        };
        var _x203:go.GoUInt64 = (0 : go.GoUInt64);
        var _x204:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x187, (0i64 : go.GoUInt64), ((_x202 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x203 = @:tmpset0 __tmp__._0;
            _x204 = @:tmpset0 __tmp__._1;
        };
        var _x205:go.GoUInt64 = (0 : go.GoUInt64);
        var _x206:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x189, (0i64 : go.GoUInt64), ((_x204 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x205 = @:tmpset0 __tmp__._0;
            _x206 = @:tmpset0 __tmp__._1;
        };
        var _x207:go.GoUInt64 = (0 : go.GoUInt64);
        var _x208:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x191, (0i64 : go.GoUInt64), ((_x206 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x207 = @:tmpset0 __tmp__._0;
            _x208 = @:tmpset0 __tmp__._1;
        };
        var _x209:go.GoUInt64 = (0 : go.GoUInt64);
        var _x210:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x193, (0i64 : go.GoUInt64), ((_x208 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x209 = @:tmpset0 __tmp__._0;
            _x210 = @:tmpset0 __tmp__._1;
        };
        var _x211:go.GoUInt64 = (0 : go.GoUInt64);
        var _x212:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x179, (511i64 : go.GoUInt64));
            _x212 = @:tmpset0 __tmp__._0;
            _x211 = @:tmpset0 __tmp__._1;
        };
        var _x213:go.GoUInt64 = (0 : go.GoUInt64);
        var _x214:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x179, (-1i64 : go.GoUInt64));
            _x214 = @:tmpset0 __tmp__._0;
            _x213 = @:tmpset0 __tmp__._1;
        };
        var _x215:go.GoUInt64 = (0 : go.GoUInt64);
        var _x216:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x179, (-1i64 : go.GoUInt64));
            _x216 = @:tmpset0 __tmp__._0;
            _x215 = @:tmpset0 __tmp__._1;
        };
        var _x217:go.GoUInt64 = (0 : go.GoUInt64);
        var _x218:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x179, (-1i64 : go.GoUInt64));
            _x218 = @:tmpset0 __tmp__._0;
            _x217 = @:tmpset0 __tmp__._1;
        };
        var _x219:go.GoUInt64 = (0 : go.GoUInt64);
        var _x220:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x179, (-1i64 : go.GoUInt64));
            _x220 = @:tmpset0 __tmp__._0;
            _x219 = @:tmpset0 __tmp__._1;
        };
        var _x221:go.GoUInt64 = (0 : go.GoUInt64);
        var _x222:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x179, (-1i64 : go.GoUInt64));
            _x222 = @:tmpset0 __tmp__._0;
            _x221 = @:tmpset0 __tmp__._1;
        };
        var _x223:go.GoUInt64 = (0 : go.GoUInt64);
        var _x224:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x179, (-1i64 : go.GoUInt64));
            _x224 = @:tmpset0 __tmp__._0;
            _x223 = @:tmpset0 __tmp__._1;
        };
        var _x225:go.GoUInt64 = (0 : go.GoUInt64);
        var _x226:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x179, (-1i64 : go.GoUInt64));
            _x226 = @:tmpset0 __tmp__._0;
            _x225 = @:tmpset0 __tmp__._1;
        };
        var _x227:go.GoUInt64 = (0 : go.GoUInt64);
        var _x228:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x179, (-1i64 : go.GoUInt64));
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
        var _x246:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x179, _x227, (0i64 : go.GoUInt64));
            _x246 = @:tmpset0 __tmp__._1;
        };
        var _x247:go.GoUInt64 = (0 : go.GoUInt64);
        var _x248:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x197, _x229, ((_x246 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x247 = @:tmpset0 __tmp__._0;
            _x248 = @:tmpset0 __tmp__._1;
        };
        var _x249:go.GoUInt64 = (0 : go.GoUInt64);
        var _x250:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x199, _x231, ((_x248 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x249 = @:tmpset0 __tmp__._0;
            _x250 = @:tmpset0 __tmp__._1;
        };
        var _x251:go.GoUInt64 = (0 : go.GoUInt64);
        var _x252:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x201, _x233, ((_x250 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x251 = @:tmpset0 __tmp__._0;
            _x252 = @:tmpset0 __tmp__._1;
        };
        var _x253:go.GoUInt64 = (0 : go.GoUInt64);
        var _x254:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x203, _x235, ((_x252 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x253 = @:tmpset0 __tmp__._0;
            _x254 = @:tmpset0 __tmp__._1;
        };
        var _x255:go.GoUInt64 = (0 : go.GoUInt64);
        var _x256:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x205, _x237, ((_x254 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x255 = @:tmpset0 __tmp__._0;
            _x256 = @:tmpset0 __tmp__._1;
        };
        var _x257:go.GoUInt64 = (0 : go.GoUInt64);
        var _x258:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x207, _x239, ((_x256 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x257 = @:tmpset0 __tmp__._0;
            _x258 = @:tmpset0 __tmp__._1;
        };
        var _x259:go.GoUInt64 = (0 : go.GoUInt64);
        var _x260:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x209, _x241, ((_x258 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x259 = @:tmpset0 __tmp__._0;
            _x260 = @:tmpset0 __tmp__._1;
        };
        var _x261:go.GoUInt64 = (0 : go.GoUInt64);
        var _x262:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x210 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x194 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x176 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x144 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x243, ((_x260 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x261 = @:tmpset0 __tmp__._0;
            _x262 = @:tmpset0 __tmp__._1;
        };
        var _x263:go.GoUInt64 = (0 : go.GoUInt64);
        var _x264:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_arg1[(5 : go.GoInt)], (70368744177664i64 : go.GoUInt64));
            _x264 = @:tmpset0 __tmp__._0;
            _x263 = @:tmpset0 __tmp__._1;
        };
        var _x265:go.GoUInt64 = (0 : go.GoUInt64);
        var _x266:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x249, _x263, (0i64 : go.GoUInt64));
            _x265 = @:tmpset0 __tmp__._0;
            _x266 = @:tmpset0 __tmp__._1;
        };
        var _x267:go.GoUInt64 = (0 : go.GoUInt64);
        var _x268:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x251, _x264, ((_x266 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x267 = @:tmpset0 __tmp__._0;
            _x268 = @:tmpset0 __tmp__._1;
        };
        var _x269:go.GoUInt64 = (0 : go.GoUInt64);
        var _x270:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x253, (0i64 : go.GoUInt64), ((_x268 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x269 = @:tmpset0 __tmp__._0;
            _x270 = @:tmpset0 __tmp__._1;
        };
        var _x271:go.GoUInt64 = (0 : go.GoUInt64);
        var _x272:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x255, (0i64 : go.GoUInt64), ((_x270 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x271 = @:tmpset0 __tmp__._0;
            _x272 = @:tmpset0 __tmp__._1;
        };
        var _x273:go.GoUInt64 = (0 : go.GoUInt64);
        var _x274:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x257, (0i64 : go.GoUInt64), ((_x272 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x273 = @:tmpset0 __tmp__._0;
            _x274 = @:tmpset0 __tmp__._1;
        };
        var _x275:go.GoUInt64 = (0 : go.GoUInt64);
        var _x276:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x259, (0i64 : go.GoUInt64), ((_x274 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x275 = @:tmpset0 __tmp__._0;
            _x276 = @:tmpset0 __tmp__._1;
        };
        var _x277:go.GoUInt64 = (0 : go.GoUInt64);
        var _x278:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x261, (0i64 : go.GoUInt64), ((_x276 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x277 = @:tmpset0 __tmp__._0;
            _x278 = @:tmpset0 __tmp__._1;
        };
        var _x279:go.GoUInt64 = (0 : go.GoUInt64);
        var _x280:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x247, (511i64 : go.GoUInt64));
            _x280 = @:tmpset0 __tmp__._0;
            _x279 = @:tmpset0 __tmp__._1;
        };
        var _x281:go.GoUInt64 = (0 : go.GoUInt64);
        var _x282:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x247, (-1i64 : go.GoUInt64));
            _x282 = @:tmpset0 __tmp__._0;
            _x281 = @:tmpset0 __tmp__._1;
        };
        var _x283:go.GoUInt64 = (0 : go.GoUInt64);
        var _x284:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x247, (-1i64 : go.GoUInt64));
            _x284 = @:tmpset0 __tmp__._0;
            _x283 = @:tmpset0 __tmp__._1;
        };
        var _x285:go.GoUInt64 = (0 : go.GoUInt64);
        var _x286:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x247, (-1i64 : go.GoUInt64));
            _x286 = @:tmpset0 __tmp__._0;
            _x285 = @:tmpset0 __tmp__._1;
        };
        var _x287:go.GoUInt64 = (0 : go.GoUInt64);
        var _x288:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x247, (-1i64 : go.GoUInt64));
            _x288 = @:tmpset0 __tmp__._0;
            _x287 = @:tmpset0 __tmp__._1;
        };
        var _x289:go.GoUInt64 = (0 : go.GoUInt64);
        var _x290:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x247, (-1i64 : go.GoUInt64));
            _x290 = @:tmpset0 __tmp__._0;
            _x289 = @:tmpset0 __tmp__._1;
        };
        var _x291:go.GoUInt64 = (0 : go.GoUInt64);
        var _x292:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x247, (-1i64 : go.GoUInt64));
            _x292 = @:tmpset0 __tmp__._0;
            _x291 = @:tmpset0 __tmp__._1;
        };
        var _x293:go.GoUInt64 = (0 : go.GoUInt64);
        var _x294:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x247, (-1i64 : go.GoUInt64));
            _x294 = @:tmpset0 __tmp__._0;
            _x293 = @:tmpset0 __tmp__._1;
        };
        var _x295:go.GoUInt64 = (0 : go.GoUInt64);
        var _x296:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x247, (-1i64 : go.GoUInt64));
            _x296 = @:tmpset0 __tmp__._0;
            _x295 = @:tmpset0 __tmp__._1;
        };
        var _x297:go.GoUInt64 = (0 : go.GoUInt64);
        var _x298:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x296, _x293, (0i64 : go.GoUInt64));
            _x297 = @:tmpset0 __tmp__._0;
            _x298 = @:tmpset0 __tmp__._1;
        };
        var _x299:go.GoUInt64 = (0 : go.GoUInt64);
        var _x300:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x294, _x291, ((_x298 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x299 = @:tmpset0 __tmp__._0;
            _x300 = @:tmpset0 __tmp__._1;
        };
        var _x301:go.GoUInt64 = (0 : go.GoUInt64);
        var _x302:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x292, _x289, ((_x300 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x301 = @:tmpset0 __tmp__._0;
            _x302 = @:tmpset0 __tmp__._1;
        };
        var _x303:go.GoUInt64 = (0 : go.GoUInt64);
        var _x304:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x290, _x287, ((_x302 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x303 = @:tmpset0 __tmp__._0;
            _x304 = @:tmpset0 __tmp__._1;
        };
        var _x305:go.GoUInt64 = (0 : go.GoUInt64);
        var _x306:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x288, _x285, ((_x304 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x305 = @:tmpset0 __tmp__._0;
            _x306 = @:tmpset0 __tmp__._1;
        };
        var _x307:go.GoUInt64 = (0 : go.GoUInt64);
        var _x308:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x286, _x283, ((_x306 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x307 = @:tmpset0 __tmp__._0;
            _x308 = @:tmpset0 __tmp__._1;
        };
        var _x309:go.GoUInt64 = (0 : go.GoUInt64);
        var _x310:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x284, _x281, ((_x308 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x309 = @:tmpset0 __tmp__._0;
            _x310 = @:tmpset0 __tmp__._1;
        };
        var _x311:go.GoUInt64 = (0 : go.GoUInt64);
        var _x312:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x282, _x279, ((_x310 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x311 = @:tmpset0 __tmp__._0;
            _x312 = @:tmpset0 __tmp__._1;
        };
        var _x314:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x247, _x295, (0i64 : go.GoUInt64));
            _x314 = @:tmpset0 __tmp__._1;
        };
        var _x315:go.GoUInt64 = (0 : go.GoUInt64);
        var _x316:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x265, _x297, ((_x314 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x315 = @:tmpset0 __tmp__._0;
            _x316 = @:tmpset0 __tmp__._1;
        };
        var _x317:go.GoUInt64 = (0 : go.GoUInt64);
        var _x318:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x267, _x299, ((_x316 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x317 = @:tmpset0 __tmp__._0;
            _x318 = @:tmpset0 __tmp__._1;
        };
        var _x319:go.GoUInt64 = (0 : go.GoUInt64);
        var _x320:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x269, _x301, ((_x318 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x319 = @:tmpset0 __tmp__._0;
            _x320 = @:tmpset0 __tmp__._1;
        };
        var _x321:go.GoUInt64 = (0 : go.GoUInt64);
        var _x322:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x271, _x303, ((_x320 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x321 = @:tmpset0 __tmp__._0;
            _x322 = @:tmpset0 __tmp__._1;
        };
        var _x323:go.GoUInt64 = (0 : go.GoUInt64);
        var _x324:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x273, _x305, ((_x322 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x323 = @:tmpset0 __tmp__._0;
            _x324 = @:tmpset0 __tmp__._1;
        };
        var _x325:go.GoUInt64 = (0 : go.GoUInt64);
        var _x326:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x275, _x307, ((_x324 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x325 = @:tmpset0 __tmp__._0;
            _x326 = @:tmpset0 __tmp__._1;
        };
        var _x327:go.GoUInt64 = (0 : go.GoUInt64);
        var _x328:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x277, _x309, ((_x326 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x327 = @:tmpset0 __tmp__._0;
            _x328 = @:tmpset0 __tmp__._1;
        };
        var _x329:go.GoUInt64 = (0 : go.GoUInt64);
        var _x330:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x278 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x262 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x244 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x212 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x311, ((_x328 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x329 = @:tmpset0 __tmp__._0;
            _x330 = @:tmpset0 __tmp__._1;
        };
        var _x331:go.GoUInt64 = (0 : go.GoUInt64);
        var _x332:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_arg1[(6 : go.GoInt)], (70368744177664i64 : go.GoUInt64));
            _x332 = @:tmpset0 __tmp__._0;
            _x331 = @:tmpset0 __tmp__._1;
        };
        var _x333:go.GoUInt64 = (0 : go.GoUInt64);
        var _x334:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x317, _x331, (0i64 : go.GoUInt64));
            _x333 = @:tmpset0 __tmp__._0;
            _x334 = @:tmpset0 __tmp__._1;
        };
        var _x335:go.GoUInt64 = (0 : go.GoUInt64);
        var _x336:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x319, _x332, ((_x334 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x335 = @:tmpset0 __tmp__._0;
            _x336 = @:tmpset0 __tmp__._1;
        };
        var _x337:go.GoUInt64 = (0 : go.GoUInt64);
        var _x338:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x321, (0i64 : go.GoUInt64), ((_x336 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x337 = @:tmpset0 __tmp__._0;
            _x338 = @:tmpset0 __tmp__._1;
        };
        var _x339:go.GoUInt64 = (0 : go.GoUInt64);
        var _x340:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x323, (0i64 : go.GoUInt64), ((_x338 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x339 = @:tmpset0 __tmp__._0;
            _x340 = @:tmpset0 __tmp__._1;
        };
        var _x341:go.GoUInt64 = (0 : go.GoUInt64);
        var _x342:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x325, (0i64 : go.GoUInt64), ((_x340 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x341 = @:tmpset0 __tmp__._0;
            _x342 = @:tmpset0 __tmp__._1;
        };
        var _x343:go.GoUInt64 = (0 : go.GoUInt64);
        var _x344:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x327, (0i64 : go.GoUInt64), ((_x342 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x343 = @:tmpset0 __tmp__._0;
            _x344 = @:tmpset0 __tmp__._1;
        };
        var _x345:go.GoUInt64 = (0 : go.GoUInt64);
        var _x346:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x329, (0i64 : go.GoUInt64), ((_x344 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x345 = @:tmpset0 __tmp__._0;
            _x346 = @:tmpset0 __tmp__._1;
        };
        var _x347:go.GoUInt64 = (0 : go.GoUInt64);
        var _x348:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x315, (511i64 : go.GoUInt64));
            _x348 = @:tmpset0 __tmp__._0;
            _x347 = @:tmpset0 __tmp__._1;
        };
        var _x349:go.GoUInt64 = (0 : go.GoUInt64);
        var _x350:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x315, (-1i64 : go.GoUInt64));
            _x350 = @:tmpset0 __tmp__._0;
            _x349 = @:tmpset0 __tmp__._1;
        };
        var _x351:go.GoUInt64 = (0 : go.GoUInt64);
        var _x352:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x315, (-1i64 : go.GoUInt64));
            _x352 = @:tmpset0 __tmp__._0;
            _x351 = @:tmpset0 __tmp__._1;
        };
        var _x353:go.GoUInt64 = (0 : go.GoUInt64);
        var _x354:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x315, (-1i64 : go.GoUInt64));
            _x354 = @:tmpset0 __tmp__._0;
            _x353 = @:tmpset0 __tmp__._1;
        };
        var _x355:go.GoUInt64 = (0 : go.GoUInt64);
        var _x356:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x315, (-1i64 : go.GoUInt64));
            _x356 = @:tmpset0 __tmp__._0;
            _x355 = @:tmpset0 __tmp__._1;
        };
        var _x357:go.GoUInt64 = (0 : go.GoUInt64);
        var _x358:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x315, (-1i64 : go.GoUInt64));
            _x358 = @:tmpset0 __tmp__._0;
            _x357 = @:tmpset0 __tmp__._1;
        };
        var _x359:go.GoUInt64 = (0 : go.GoUInt64);
        var _x360:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x315, (-1i64 : go.GoUInt64));
            _x360 = @:tmpset0 __tmp__._0;
            _x359 = @:tmpset0 __tmp__._1;
        };
        var _x361:go.GoUInt64 = (0 : go.GoUInt64);
        var _x362:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x315, (-1i64 : go.GoUInt64));
            _x362 = @:tmpset0 __tmp__._0;
            _x361 = @:tmpset0 __tmp__._1;
        };
        var _x363:go.GoUInt64 = (0 : go.GoUInt64);
        var _x364:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x315, (-1i64 : go.GoUInt64));
            _x364 = @:tmpset0 __tmp__._0;
            _x363 = @:tmpset0 __tmp__._1;
        };
        var _x365:go.GoUInt64 = (0 : go.GoUInt64);
        var _x366:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x364, _x361, (0i64 : go.GoUInt64));
            _x365 = @:tmpset0 __tmp__._0;
            _x366 = @:tmpset0 __tmp__._1;
        };
        var _x367:go.GoUInt64 = (0 : go.GoUInt64);
        var _x368:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x362, _x359, ((_x366 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x367 = @:tmpset0 __tmp__._0;
            _x368 = @:tmpset0 __tmp__._1;
        };
        var _x369:go.GoUInt64 = (0 : go.GoUInt64);
        var _x370:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x360, _x357, ((_x368 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x369 = @:tmpset0 __tmp__._0;
            _x370 = @:tmpset0 __tmp__._1;
        };
        var _x371:go.GoUInt64 = (0 : go.GoUInt64);
        var _x372:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x358, _x355, ((_x370 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x371 = @:tmpset0 __tmp__._0;
            _x372 = @:tmpset0 __tmp__._1;
        };
        var _x373:go.GoUInt64 = (0 : go.GoUInt64);
        var _x374:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x356, _x353, ((_x372 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x373 = @:tmpset0 __tmp__._0;
            _x374 = @:tmpset0 __tmp__._1;
        };
        var _x375:go.GoUInt64 = (0 : go.GoUInt64);
        var _x376:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x354, _x351, ((_x374 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x375 = @:tmpset0 __tmp__._0;
            _x376 = @:tmpset0 __tmp__._1;
        };
        var _x377:go.GoUInt64 = (0 : go.GoUInt64);
        var _x378:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x352, _x349, ((_x376 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x377 = @:tmpset0 __tmp__._0;
            _x378 = @:tmpset0 __tmp__._1;
        };
        var _x379:go.GoUInt64 = (0 : go.GoUInt64);
        var _x380:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x350, _x347, ((_x378 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x379 = @:tmpset0 __tmp__._0;
            _x380 = @:tmpset0 __tmp__._1;
        };
        var _x382:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x315, _x363, (0i64 : go.GoUInt64));
            _x382 = @:tmpset0 __tmp__._1;
        };
        var _x383:go.GoUInt64 = (0 : go.GoUInt64);
        var _x384:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x333, _x365, ((_x382 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x383 = @:tmpset0 __tmp__._0;
            _x384 = @:tmpset0 __tmp__._1;
        };
        var _x385:go.GoUInt64 = (0 : go.GoUInt64);
        var _x386:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x335, _x367, ((_x384 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x385 = @:tmpset0 __tmp__._0;
            _x386 = @:tmpset0 __tmp__._1;
        };
        var _x387:go.GoUInt64 = (0 : go.GoUInt64);
        var _x388:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x337, _x369, ((_x386 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x387 = @:tmpset0 __tmp__._0;
            _x388 = @:tmpset0 __tmp__._1;
        };
        var _x389:go.GoUInt64 = (0 : go.GoUInt64);
        var _x390:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x339, _x371, ((_x388 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x389 = @:tmpset0 __tmp__._0;
            _x390 = @:tmpset0 __tmp__._1;
        };
        var _x391:go.GoUInt64 = (0 : go.GoUInt64);
        var _x392:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x341, _x373, ((_x390 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x391 = @:tmpset0 __tmp__._0;
            _x392 = @:tmpset0 __tmp__._1;
        };
        var _x393:go.GoUInt64 = (0 : go.GoUInt64);
        var _x394:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x343, _x375, ((_x392 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x393 = @:tmpset0 __tmp__._0;
            _x394 = @:tmpset0 __tmp__._1;
        };
        var _x395:go.GoUInt64 = (0 : go.GoUInt64);
        var _x396:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x345, _x377, ((_x394 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x395 = @:tmpset0 __tmp__._0;
            _x396 = @:tmpset0 __tmp__._1;
        };
        var _x397:go.GoUInt64 = (0 : go.GoUInt64);
        var _x398:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x346 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x330 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x312 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x280 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x379, ((_x396 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x397 = @:tmpset0 __tmp__._0;
            _x398 = @:tmpset0 __tmp__._1;
        };
        var _x399:go.GoUInt64 = (0 : go.GoUInt64);
        var _x400:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_arg1[(7 : go.GoInt)], (70368744177664i64 : go.GoUInt64));
            _x400 = @:tmpset0 __tmp__._0;
            _x399 = @:tmpset0 __tmp__._1;
        };
        var _x401:go.GoUInt64 = (0 : go.GoUInt64);
        var _x402:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x385, _x399, (0i64 : go.GoUInt64));
            _x401 = @:tmpset0 __tmp__._0;
            _x402 = @:tmpset0 __tmp__._1;
        };
        var _x403:go.GoUInt64 = (0 : go.GoUInt64);
        var _x404:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x387, _x400, ((_x402 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x403 = @:tmpset0 __tmp__._0;
            _x404 = @:tmpset0 __tmp__._1;
        };
        var _x405:go.GoUInt64 = (0 : go.GoUInt64);
        var _x406:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x389, (0i64 : go.GoUInt64), ((_x404 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x405 = @:tmpset0 __tmp__._0;
            _x406 = @:tmpset0 __tmp__._1;
        };
        var _x407:go.GoUInt64 = (0 : go.GoUInt64);
        var _x408:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x391, (0i64 : go.GoUInt64), ((_x406 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x407 = @:tmpset0 __tmp__._0;
            _x408 = @:tmpset0 __tmp__._1;
        };
        var _x409:go.GoUInt64 = (0 : go.GoUInt64);
        var _x410:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x393, (0i64 : go.GoUInt64), ((_x408 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x409 = @:tmpset0 __tmp__._0;
            _x410 = @:tmpset0 __tmp__._1;
        };
        var _x411:go.GoUInt64 = (0 : go.GoUInt64);
        var _x412:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x395, (0i64 : go.GoUInt64), ((_x410 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x411 = @:tmpset0 __tmp__._0;
            _x412 = @:tmpset0 __tmp__._1;
        };
        var _x413:go.GoUInt64 = (0 : go.GoUInt64);
        var _x414:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x397, (0i64 : go.GoUInt64), ((_x412 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x413 = @:tmpset0 __tmp__._0;
            _x414 = @:tmpset0 __tmp__._1;
        };
        var _x415:go.GoUInt64 = (0 : go.GoUInt64);
        var _x416:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x383, (511i64 : go.GoUInt64));
            _x416 = @:tmpset0 __tmp__._0;
            _x415 = @:tmpset0 __tmp__._1;
        };
        var _x417:go.GoUInt64 = (0 : go.GoUInt64);
        var _x418:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x383, (-1i64 : go.GoUInt64));
            _x418 = @:tmpset0 __tmp__._0;
            _x417 = @:tmpset0 __tmp__._1;
        };
        var _x419:go.GoUInt64 = (0 : go.GoUInt64);
        var _x420:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x383, (-1i64 : go.GoUInt64));
            _x420 = @:tmpset0 __tmp__._0;
            _x419 = @:tmpset0 __tmp__._1;
        };
        var _x421:go.GoUInt64 = (0 : go.GoUInt64);
        var _x422:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x383, (-1i64 : go.GoUInt64));
            _x422 = @:tmpset0 __tmp__._0;
            _x421 = @:tmpset0 __tmp__._1;
        };
        var _x423:go.GoUInt64 = (0 : go.GoUInt64);
        var _x424:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x383, (-1i64 : go.GoUInt64));
            _x424 = @:tmpset0 __tmp__._0;
            _x423 = @:tmpset0 __tmp__._1;
        };
        var _x425:go.GoUInt64 = (0 : go.GoUInt64);
        var _x426:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x383, (-1i64 : go.GoUInt64));
            _x426 = @:tmpset0 __tmp__._0;
            _x425 = @:tmpset0 __tmp__._1;
        };
        var _x427:go.GoUInt64 = (0 : go.GoUInt64);
        var _x428:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x383, (-1i64 : go.GoUInt64));
            _x428 = @:tmpset0 __tmp__._0;
            _x427 = @:tmpset0 __tmp__._1;
        };
        var _x429:go.GoUInt64 = (0 : go.GoUInt64);
        var _x430:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x383, (-1i64 : go.GoUInt64));
            _x430 = @:tmpset0 __tmp__._0;
            _x429 = @:tmpset0 __tmp__._1;
        };
        var _x431:go.GoUInt64 = (0 : go.GoUInt64);
        var _x432:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x383, (-1i64 : go.GoUInt64));
            _x432 = @:tmpset0 __tmp__._0;
            _x431 = @:tmpset0 __tmp__._1;
        };
        var _x433:go.GoUInt64 = (0 : go.GoUInt64);
        var _x434:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x432, _x429, (0i64 : go.GoUInt64));
            _x433 = @:tmpset0 __tmp__._0;
            _x434 = @:tmpset0 __tmp__._1;
        };
        var _x435:go.GoUInt64 = (0 : go.GoUInt64);
        var _x436:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x430, _x427, ((_x434 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x435 = @:tmpset0 __tmp__._0;
            _x436 = @:tmpset0 __tmp__._1;
        };
        var _x437:go.GoUInt64 = (0 : go.GoUInt64);
        var _x438:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x428, _x425, ((_x436 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x437 = @:tmpset0 __tmp__._0;
            _x438 = @:tmpset0 __tmp__._1;
        };
        var _x439:go.GoUInt64 = (0 : go.GoUInt64);
        var _x440:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x426, _x423, ((_x438 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x439 = @:tmpset0 __tmp__._0;
            _x440 = @:tmpset0 __tmp__._1;
        };
        var _x441:go.GoUInt64 = (0 : go.GoUInt64);
        var _x442:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x424, _x421, ((_x440 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x441 = @:tmpset0 __tmp__._0;
            _x442 = @:tmpset0 __tmp__._1;
        };
        var _x443:go.GoUInt64 = (0 : go.GoUInt64);
        var _x444:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x422, _x419, ((_x442 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x443 = @:tmpset0 __tmp__._0;
            _x444 = @:tmpset0 __tmp__._1;
        };
        var _x445:go.GoUInt64 = (0 : go.GoUInt64);
        var _x446:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x420, _x417, ((_x444 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x445 = @:tmpset0 __tmp__._0;
            _x446 = @:tmpset0 __tmp__._1;
        };
        var _x447:go.GoUInt64 = (0 : go.GoUInt64);
        var _x448:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x418, _x415, ((_x446 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x447 = @:tmpset0 __tmp__._0;
            _x448 = @:tmpset0 __tmp__._1;
        };
        var _x450:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x383, _x431, (0i64 : go.GoUInt64));
            _x450 = @:tmpset0 __tmp__._1;
        };
        var _x451:go.GoUInt64 = (0 : go.GoUInt64);
        var _x452:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x401, _x433, ((_x450 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x451 = @:tmpset0 __tmp__._0;
            _x452 = @:tmpset0 __tmp__._1;
        };
        var _x453:go.GoUInt64 = (0 : go.GoUInt64);
        var _x454:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x403, _x435, ((_x452 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x453 = @:tmpset0 __tmp__._0;
            _x454 = @:tmpset0 __tmp__._1;
        };
        var _x455:go.GoUInt64 = (0 : go.GoUInt64);
        var _x456:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x405, _x437, ((_x454 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x455 = @:tmpset0 __tmp__._0;
            _x456 = @:tmpset0 __tmp__._1;
        };
        var _x457:go.GoUInt64 = (0 : go.GoUInt64);
        var _x458:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x407, _x439, ((_x456 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x457 = @:tmpset0 __tmp__._0;
            _x458 = @:tmpset0 __tmp__._1;
        };
        var _x459:go.GoUInt64 = (0 : go.GoUInt64);
        var _x460:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x409, _x441, ((_x458 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x459 = @:tmpset0 __tmp__._0;
            _x460 = @:tmpset0 __tmp__._1;
        };
        var _x461:go.GoUInt64 = (0 : go.GoUInt64);
        var _x462:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x411, _x443, ((_x460 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x461 = @:tmpset0 __tmp__._0;
            _x462 = @:tmpset0 __tmp__._1;
        };
        var _x463:go.GoUInt64 = (0 : go.GoUInt64);
        var _x464:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x413, _x445, ((_x462 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x463 = @:tmpset0 __tmp__._0;
            _x464 = @:tmpset0 __tmp__._1;
        };
        var _x465:go.GoUInt64 = (0 : go.GoUInt64);
        var _x466:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x414 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x398 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x380 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x348 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x447, ((_x464 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x465 = @:tmpset0 __tmp__._0;
            _x466 = @:tmpset0 __tmp__._1;
        };
        var _x467:go.GoUInt64 = (0 : go.GoUInt64);
        var _x468:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_arg1[(8 : go.GoInt)], (70368744177664i64 : go.GoUInt64));
            _x468 = @:tmpset0 __tmp__._0;
            _x467 = @:tmpset0 __tmp__._1;
        };
        var _x469:go.GoUInt64 = (0 : go.GoUInt64);
        var _x470:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x453, _x467, (0i64 : go.GoUInt64));
            _x469 = @:tmpset0 __tmp__._0;
            _x470 = @:tmpset0 __tmp__._1;
        };
        var _x471:go.GoUInt64 = (0 : go.GoUInt64);
        var _x472:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x455, _x468, ((_x470 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x471 = @:tmpset0 __tmp__._0;
            _x472 = @:tmpset0 __tmp__._1;
        };
        var _x473:go.GoUInt64 = (0 : go.GoUInt64);
        var _x474:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x457, (0i64 : go.GoUInt64), ((_x472 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x473 = @:tmpset0 __tmp__._0;
            _x474 = @:tmpset0 __tmp__._1;
        };
        var _x475:go.GoUInt64 = (0 : go.GoUInt64);
        var _x476:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x459, (0i64 : go.GoUInt64), ((_x474 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x475 = @:tmpset0 __tmp__._0;
            _x476 = @:tmpset0 __tmp__._1;
        };
        var _x477:go.GoUInt64 = (0 : go.GoUInt64);
        var _x478:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x461, (0i64 : go.GoUInt64), ((_x476 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x477 = @:tmpset0 __tmp__._0;
            _x478 = @:tmpset0 __tmp__._1;
        };
        var _x479:go.GoUInt64 = (0 : go.GoUInt64);
        var _x480:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x463, (0i64 : go.GoUInt64), ((_x478 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x479 = @:tmpset0 __tmp__._0;
            _x480 = @:tmpset0 __tmp__._1;
        };
        var _x481:go.GoUInt64 = (0 : go.GoUInt64);
        var _x482:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x465, (0i64 : go.GoUInt64), ((_x480 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x481 = @:tmpset0 __tmp__._0;
            _x482 = @:tmpset0 __tmp__._1;
        };
        var _x483:go.GoUInt64 = (0 : go.GoUInt64);
        var _x484:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x451, (511i64 : go.GoUInt64));
            _x484 = @:tmpset0 __tmp__._0;
            _x483 = @:tmpset0 __tmp__._1;
        };
        var _x485:go.GoUInt64 = (0 : go.GoUInt64);
        var _x486:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x451, (-1i64 : go.GoUInt64));
            _x486 = @:tmpset0 __tmp__._0;
            _x485 = @:tmpset0 __tmp__._1;
        };
        var _x487:go.GoUInt64 = (0 : go.GoUInt64);
        var _x488:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x451, (-1i64 : go.GoUInt64));
            _x488 = @:tmpset0 __tmp__._0;
            _x487 = @:tmpset0 __tmp__._1;
        };
        var _x489:go.GoUInt64 = (0 : go.GoUInt64);
        var _x490:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x451, (-1i64 : go.GoUInt64));
            _x490 = @:tmpset0 __tmp__._0;
            _x489 = @:tmpset0 __tmp__._1;
        };
        var _x491:go.GoUInt64 = (0 : go.GoUInt64);
        var _x492:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x451, (-1i64 : go.GoUInt64));
            _x492 = @:tmpset0 __tmp__._0;
            _x491 = @:tmpset0 __tmp__._1;
        };
        var _x493:go.GoUInt64 = (0 : go.GoUInt64);
        var _x494:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x451, (-1i64 : go.GoUInt64));
            _x494 = @:tmpset0 __tmp__._0;
            _x493 = @:tmpset0 __tmp__._1;
        };
        var _x495:go.GoUInt64 = (0 : go.GoUInt64);
        var _x496:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x451, (-1i64 : go.GoUInt64));
            _x496 = @:tmpset0 __tmp__._0;
            _x495 = @:tmpset0 __tmp__._1;
        };
        var _x497:go.GoUInt64 = (0 : go.GoUInt64);
        var _x498:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x451, (-1i64 : go.GoUInt64));
            _x498 = @:tmpset0 __tmp__._0;
            _x497 = @:tmpset0 __tmp__._1;
        };
        var _x499:go.GoUInt64 = (0 : go.GoUInt64);
        var _x500:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x451, (-1i64 : go.GoUInt64));
            _x500 = @:tmpset0 __tmp__._0;
            _x499 = @:tmpset0 __tmp__._1;
        };
        var _x501:go.GoUInt64 = (0 : go.GoUInt64);
        var _x502:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x500, _x497, (0i64 : go.GoUInt64));
            _x501 = @:tmpset0 __tmp__._0;
            _x502 = @:tmpset0 __tmp__._1;
        };
        var _x503:go.GoUInt64 = (0 : go.GoUInt64);
        var _x504:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x498, _x495, ((_x502 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x503 = @:tmpset0 __tmp__._0;
            _x504 = @:tmpset0 __tmp__._1;
        };
        var _x505:go.GoUInt64 = (0 : go.GoUInt64);
        var _x506:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x496, _x493, ((_x504 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x505 = @:tmpset0 __tmp__._0;
            _x506 = @:tmpset0 __tmp__._1;
        };
        var _x507:go.GoUInt64 = (0 : go.GoUInt64);
        var _x508:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x494, _x491, ((_x506 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x507 = @:tmpset0 __tmp__._0;
            _x508 = @:tmpset0 __tmp__._1;
        };
        var _x509:go.GoUInt64 = (0 : go.GoUInt64);
        var _x510:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x492, _x489, ((_x508 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x509 = @:tmpset0 __tmp__._0;
            _x510 = @:tmpset0 __tmp__._1;
        };
        var _x511:go.GoUInt64 = (0 : go.GoUInt64);
        var _x512:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x490, _x487, ((_x510 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x511 = @:tmpset0 __tmp__._0;
            _x512 = @:tmpset0 __tmp__._1;
        };
        var _x513:go.GoUInt64 = (0 : go.GoUInt64);
        var _x514:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x488, _x485, ((_x512 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x513 = @:tmpset0 __tmp__._0;
            _x514 = @:tmpset0 __tmp__._1;
        };
        var _x515:go.GoUInt64 = (0 : go.GoUInt64);
        var _x516:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x486, _x483, ((_x514 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x515 = @:tmpset0 __tmp__._0;
            _x516 = @:tmpset0 __tmp__._1;
        };
        var _x518:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x451, _x499, (0i64 : go.GoUInt64));
            _x518 = @:tmpset0 __tmp__._1;
        };
        var _x519:go.GoUInt64 = (0 : go.GoUInt64);
        var _x520:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x469, _x501, ((_x518 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x519 = @:tmpset0 __tmp__._0;
            _x520 = @:tmpset0 __tmp__._1;
        };
        var _x521:go.GoUInt64 = (0 : go.GoUInt64);
        var _x522:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x471, _x503, ((_x520 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x521 = @:tmpset0 __tmp__._0;
            _x522 = @:tmpset0 __tmp__._1;
        };
        var _x523:go.GoUInt64 = (0 : go.GoUInt64);
        var _x524:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x473, _x505, ((_x522 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x523 = @:tmpset0 __tmp__._0;
            _x524 = @:tmpset0 __tmp__._1;
        };
        var _x525:go.GoUInt64 = (0 : go.GoUInt64);
        var _x526:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x475, _x507, ((_x524 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x525 = @:tmpset0 __tmp__._0;
            _x526 = @:tmpset0 __tmp__._1;
        };
        var _x527:go.GoUInt64 = (0 : go.GoUInt64);
        var _x528:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x477, _x509, ((_x526 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x527 = @:tmpset0 __tmp__._0;
            _x528 = @:tmpset0 __tmp__._1;
        };
        var _x529:go.GoUInt64 = (0 : go.GoUInt64);
        var _x530:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x479, _x511, ((_x528 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x529 = @:tmpset0 __tmp__._0;
            _x530 = @:tmpset0 __tmp__._1;
        };
        var _x531:go.GoUInt64 = (0 : go.GoUInt64);
        var _x532:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x481, _x513, ((_x530 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x531 = @:tmpset0 __tmp__._0;
            _x532 = @:tmpset0 __tmp__._1;
        };
        var _x533:go.GoUInt64 = (0 : go.GoUInt64);
        var _x534:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x482 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x466 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x448 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x416 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x515, ((_x532 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x533 = @:tmpset0 __tmp__._0;
            _x534 = @:tmpset0 __tmp__._1;
        };
        var _x535 = ((((_x534 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x516 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x484 : go.GoUInt64)) : go.GoUInt64) : go.GoUInt64);
        var _x536:go.GoUInt64 = (0 : go.GoUInt64);
        var _x537:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x519, (-1i64 : go.GoUInt64), (0i64 : go.GoUInt64));
            _x536 = @:tmpset0 __tmp__._0;
            _x537 = @:tmpset0 __tmp__._1;
        };
        var _x538:go.GoUInt64 = (0 : go.GoUInt64);
        var _x539:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x521, (-1i64 : go.GoUInt64), ((_x537 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x538 = @:tmpset0 __tmp__._0;
            _x539 = @:tmpset0 __tmp__._1;
        };
        var _x540:go.GoUInt64 = (0 : go.GoUInt64);
        var _x541:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x523, (-1i64 : go.GoUInt64), ((_x539 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x540 = @:tmpset0 __tmp__._0;
            _x541 = @:tmpset0 __tmp__._1;
        };
        var _x542:go.GoUInt64 = (0 : go.GoUInt64);
        var _x543:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x525, (-1i64 : go.GoUInt64), ((_x541 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x542 = @:tmpset0 __tmp__._0;
            _x543 = @:tmpset0 __tmp__._1;
        };
        var _x544:go.GoUInt64 = (0 : go.GoUInt64);
        var _x545:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x527, (-1i64 : go.GoUInt64), ((_x543 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x544 = @:tmpset0 __tmp__._0;
            _x545 = @:tmpset0 __tmp__._1;
        };
        var _x546:go.GoUInt64 = (0 : go.GoUInt64);
        var _x547:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x529, (-1i64 : go.GoUInt64), ((_x545 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x546 = @:tmpset0 __tmp__._0;
            _x547 = @:tmpset0 __tmp__._1;
        };
        var _x548:go.GoUInt64 = (0 : go.GoUInt64);
        var _x549:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x531, (-1i64 : go.GoUInt64), ((_x547 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x548 = @:tmpset0 __tmp__._0;
            _x549 = @:tmpset0 __tmp__._1;
        };
        var _x550:go.GoUInt64 = (0 : go.GoUInt64);
        var _x551:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x533, (-1i64 : go.GoUInt64), ((_x549 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x550 = @:tmpset0 __tmp__._0;
            _x551 = @:tmpset0 __tmp__._1;
        };
        var _x552:go.GoUInt64 = (0 : go.GoUInt64);
        var _x553:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x535, (511i64 : go.GoUInt64), ((_x551 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x552 = @:tmpset0 __tmp__._0;
            _x553 = @:tmpset0 __tmp__._1;
        };
        var _x555:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64((0i64 : go.GoUInt64), (0i64 : go.GoUInt64), ((_x553 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x555 = @:tmpset0 __tmp__._1;
        };
        var _x556:go.GoUInt64 = (0 : go.GoUInt64), _x556__pointer__ = go.Go.pointer(_x556);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5108"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x556__pointer__, (_x555 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x536, _x519);
        var _x557:go.GoUInt64 = (0 : go.GoUInt64), _x557__pointer__ = go.Go.pointer(_x557);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5110"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x557__pointer__, (_x555 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x538, _x521);
        var _x558:go.GoUInt64 = (0 : go.GoUInt64), _x558__pointer__ = go.Go.pointer(_x558);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5112"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x558__pointer__, (_x555 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x540, _x523);
        var _x559:go.GoUInt64 = (0 : go.GoUInt64), _x559__pointer__ = go.Go.pointer(_x559);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5114"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x559__pointer__, (_x555 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x542, _x525);
        var _x560:go.GoUInt64 = (0 : go.GoUInt64), _x560__pointer__ = go.Go.pointer(_x560);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5116"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x560__pointer__, (_x555 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x544, _x527);
        var _x561:go.GoUInt64 = (0 : go.GoUInt64), _x561__pointer__ = go.Go.pointer(_x561);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5118"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x561__pointer__, (_x555 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x546, _x529);
        var _x562:go.GoUInt64 = (0 : go.GoUInt64), _x562__pointer__ = go.Go.pointer(_x562);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5120"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x562__pointer__, (_x555 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x548, _x531);
        var _x563:go.GoUInt64 = (0 : go.GoUInt64), _x563__pointer__ = go.Go.pointer(_x563);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5122"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x563__pointer__, (_x555 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x550, _x533);
        var _x564:go.GoUInt64 = (0 : go.GoUInt64), _x564__pointer__ = go.Go.pointer(_x564);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L5124"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x564__pointer__, (_x555 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x552, _x535);
        _out1[(0 : go.GoInt)] = _x556;
        _out1[(1 : go.GoInt)] = _x557;
        _out1[(2 : go.GoInt)] = _x558;
        _out1[(3 : go.GoInt)] = _x559;
        _out1[(4 : go.GoInt)] = _x560;
        _out1[(5 : go.GoInt)] = _x561;
        _out1[(6 : go.GoInt)] = _x562;
        _out1[(7 : go.GoInt)] = _x563;
        _out1[(8 : go.GoInt)] = _x564;
    }
