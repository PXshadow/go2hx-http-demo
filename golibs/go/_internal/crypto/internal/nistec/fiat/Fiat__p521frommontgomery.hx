package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p521FromMontgomery(_out1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521nonmontgomerydomainfieldelement.T_p521NonMontgomeryDomainFieldElement>, _arg1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>):Void {
        var _x1 = (_arg1[(0 : go.GoInt)] : go.GoUInt64);
        var _x2:go.GoUInt64 = (0 : go.GoUInt64);
        var _x3:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (511i64 : go.GoUInt64));
            _x3 = @:tmpset0 __tmp__._0;
            _x2 = @:tmpset0 __tmp__._1;
        };
        var _x4:go.GoUInt64 = (0 : go.GoUInt64);
        var _x5:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x5 = @:tmpset0 __tmp__._0;
            _x4 = @:tmpset0 __tmp__._1;
        };
        var _x6:go.GoUInt64 = (0 : go.GoUInt64);
        var _x7:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x7 = @:tmpset0 __tmp__._0;
            _x6 = @:tmpset0 __tmp__._1;
        };
        var _x8:go.GoUInt64 = (0 : go.GoUInt64);
        var _x9:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x9 = @:tmpset0 __tmp__._0;
            _x8 = @:tmpset0 __tmp__._1;
        };
        var _x10:go.GoUInt64 = (0 : go.GoUInt64);
        var _x11:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x11 = @:tmpset0 __tmp__._0;
            _x10 = @:tmpset0 __tmp__._1;
        };
        var _x12:go.GoUInt64 = (0 : go.GoUInt64);
        var _x13:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x13 = @:tmpset0 __tmp__._0;
            _x12 = @:tmpset0 __tmp__._1;
        };
        var _x14:go.GoUInt64 = (0 : go.GoUInt64);
        var _x15:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x15 = @:tmpset0 __tmp__._0;
            _x14 = @:tmpset0 __tmp__._1;
        };
        var _x16:go.GoUInt64 = (0 : go.GoUInt64);
        var _x17:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x17 = @:tmpset0 __tmp__._0;
            _x16 = @:tmpset0 __tmp__._1;
        };
        var _x18:go.GoUInt64 = (0 : go.GoUInt64);
        var _x19:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x19 = @:tmpset0 __tmp__._0;
            _x18 = @:tmpset0 __tmp__._1;
        };
        var _x20:go.GoUInt64 = (0 : go.GoUInt64);
        var _x21:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x19, _x16, (0i64 : go.GoUInt64));
            _x20 = @:tmpset0 __tmp__._0;
            _x21 = @:tmpset0 __tmp__._1;
        };
        var _x22:go.GoUInt64 = (0 : go.GoUInt64);
        var _x23:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x17, _x14, ((_x21 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x22 = @:tmpset0 __tmp__._0;
            _x23 = @:tmpset0 __tmp__._1;
        };
        var _x24:go.GoUInt64 = (0 : go.GoUInt64);
        var _x25:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x15, _x12, ((_x23 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x24 = @:tmpset0 __tmp__._0;
            _x25 = @:tmpset0 __tmp__._1;
        };
        var _x26:go.GoUInt64 = (0 : go.GoUInt64);
        var _x27:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x13, _x10, ((_x25 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x26 = @:tmpset0 __tmp__._0;
            _x27 = @:tmpset0 __tmp__._1;
        };
        var _x28:go.GoUInt64 = (0 : go.GoUInt64);
        var _x29:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x11, _x8, ((_x27 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x28 = @:tmpset0 __tmp__._0;
            _x29 = @:tmpset0 __tmp__._1;
        };
        var _x30:go.GoUInt64 = (0 : go.GoUInt64);
        var _x31:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x9, _x6, ((_x29 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x30 = @:tmpset0 __tmp__._0;
            _x31 = @:tmpset0 __tmp__._1;
        };
        var _x32:go.GoUInt64 = (0 : go.GoUInt64);
        var _x33:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x7, _x4, ((_x31 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x32 = @:tmpset0 __tmp__._0;
            _x33 = @:tmpset0 __tmp__._1;
        };
        var _x34:go.GoUInt64 = (0 : go.GoUInt64);
        var _x35:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x5, _x2, ((_x33 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x34 = @:tmpset0 __tmp__._0;
            _x35 = @:tmpset0 __tmp__._1;
        };
        var _x37:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x1, _x18, (0i64 : go.GoUInt64));
            _x37 = @:tmpset0 __tmp__._1;
        };
        var _x38:go.GoUInt64 = (0 : go.GoUInt64);
        var _x39:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x20, ((_x37 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x38 = @:tmpset0 __tmp__._0;
            _x39 = @:tmpset0 __tmp__._1;
        };
        var _x40:go.GoUInt64 = (0 : go.GoUInt64);
        var _x41:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x22, ((_x39 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x40 = @:tmpset0 __tmp__._0;
            _x41 = @:tmpset0 __tmp__._1;
        };
        var _x42:go.GoUInt64 = (0 : go.GoUInt64);
        var _x43:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x24, ((_x41 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x42 = @:tmpset0 __tmp__._0;
            _x43 = @:tmpset0 __tmp__._1;
        };
        var _x44:go.GoUInt64 = (0 : go.GoUInt64);
        var _x45:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x26, ((_x43 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x44 = @:tmpset0 __tmp__._0;
            _x45 = @:tmpset0 __tmp__._1;
        };
        var _x46:go.GoUInt64 = (0 : go.GoUInt64);
        var _x47:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x28, ((_x45 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x46 = @:tmpset0 __tmp__._0;
            _x47 = @:tmpset0 __tmp__._1;
        };
        var _x48:go.GoUInt64 = (0 : go.GoUInt64);
        var _x49:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x30, ((_x47 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x48 = @:tmpset0 __tmp__._0;
            _x49 = @:tmpset0 __tmp__._1;
        };
        var _x50:go.GoUInt64 = (0 : go.GoUInt64);
        var _x51:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x32, ((_x49 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x50 = @:tmpset0 __tmp__._0;
            _x51 = @:tmpset0 __tmp__._1;
        };
        var _x52:go.GoUInt64 = (0 : go.GoUInt64);
        var _x53:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x34, ((_x51 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x52 = @:tmpset0 __tmp__._0;
            _x53 = @:tmpset0 __tmp__._1;
        };
        var _x54:go.GoUInt64 = (0 : go.GoUInt64);
        var _x55:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x38, _arg1[(1 : go.GoInt)], (0i64 : go.GoUInt64));
            _x54 = @:tmpset0 __tmp__._0;
            _x55 = @:tmpset0 __tmp__._1;
        };
        var _x56:go.GoUInt64 = (0 : go.GoUInt64);
        var _x57:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x40, (0i64 : go.GoUInt64), ((_x55 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x56 = @:tmpset0 __tmp__._0;
            _x57 = @:tmpset0 __tmp__._1;
        };
        var _x58:go.GoUInt64 = (0 : go.GoUInt64);
        var _x59:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x42, (0i64 : go.GoUInt64), ((_x57 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x58 = @:tmpset0 __tmp__._0;
            _x59 = @:tmpset0 __tmp__._1;
        };
        var _x60:go.GoUInt64 = (0 : go.GoUInt64);
        var _x61:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x44, (0i64 : go.GoUInt64), ((_x59 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x60 = @:tmpset0 __tmp__._0;
            _x61 = @:tmpset0 __tmp__._1;
        };
        var _x62:go.GoUInt64 = (0 : go.GoUInt64);
        var _x63:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x46, (0i64 : go.GoUInt64), ((_x61 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x62 = @:tmpset0 __tmp__._0;
            _x63 = @:tmpset0 __tmp__._1;
        };
        var _x64:go.GoUInt64 = (0 : go.GoUInt64);
        var _x65:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x48, (0i64 : go.GoUInt64), ((_x63 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x64 = @:tmpset0 __tmp__._0;
            _x65 = @:tmpset0 __tmp__._1;
        };
        var _x66:go.GoUInt64 = (0 : go.GoUInt64);
        var _x67:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x50, (0i64 : go.GoUInt64), ((_x65 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x66 = @:tmpset0 __tmp__._0;
            _x67 = @:tmpset0 __tmp__._1;
        };
        var _x68:go.GoUInt64 = (0 : go.GoUInt64);
        var _x69:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x52, (0i64 : go.GoUInt64), ((_x67 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x68 = @:tmpset0 __tmp__._0;
            _x69 = @:tmpset0 __tmp__._1;
        };
        var _x70:go.GoUInt64 = (0 : go.GoUInt64);
        var _x71:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (511i64 : go.GoUInt64));
            _x71 = @:tmpset0 __tmp__._0;
            _x70 = @:tmpset0 __tmp__._1;
        };
        var _x72:go.GoUInt64 = (0 : go.GoUInt64);
        var _x73:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-1i64 : go.GoUInt64));
            _x73 = @:tmpset0 __tmp__._0;
            _x72 = @:tmpset0 __tmp__._1;
        };
        var _x74:go.GoUInt64 = (0 : go.GoUInt64);
        var _x75:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-1i64 : go.GoUInt64));
            _x75 = @:tmpset0 __tmp__._0;
            _x74 = @:tmpset0 __tmp__._1;
        };
        var _x76:go.GoUInt64 = (0 : go.GoUInt64);
        var _x77:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-1i64 : go.GoUInt64));
            _x77 = @:tmpset0 __tmp__._0;
            _x76 = @:tmpset0 __tmp__._1;
        };
        var _x78:go.GoUInt64 = (0 : go.GoUInt64);
        var _x79:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-1i64 : go.GoUInt64));
            _x79 = @:tmpset0 __tmp__._0;
            _x78 = @:tmpset0 __tmp__._1;
        };
        var _x80:go.GoUInt64 = (0 : go.GoUInt64);
        var _x81:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-1i64 : go.GoUInt64));
            _x81 = @:tmpset0 __tmp__._0;
            _x80 = @:tmpset0 __tmp__._1;
        };
        var _x82:go.GoUInt64 = (0 : go.GoUInt64);
        var _x83:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-1i64 : go.GoUInt64));
            _x83 = @:tmpset0 __tmp__._0;
            _x82 = @:tmpset0 __tmp__._1;
        };
        var _x84:go.GoUInt64 = (0 : go.GoUInt64);
        var _x85:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-1i64 : go.GoUInt64));
            _x85 = @:tmpset0 __tmp__._0;
            _x84 = @:tmpset0 __tmp__._1;
        };
        var _x86:go.GoUInt64 = (0 : go.GoUInt64);
        var _x87:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-1i64 : go.GoUInt64));
            _x87 = @:tmpset0 __tmp__._0;
            _x86 = @:tmpset0 __tmp__._1;
        };
        var _x88:go.GoUInt64 = (0 : go.GoUInt64);
        var _x89:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x87, _x84, (0i64 : go.GoUInt64));
            _x88 = @:tmpset0 __tmp__._0;
            _x89 = @:tmpset0 __tmp__._1;
        };
        var _x90:go.GoUInt64 = (0 : go.GoUInt64);
        var _x91:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x85, _x82, ((_x89 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x90 = @:tmpset0 __tmp__._0;
            _x91 = @:tmpset0 __tmp__._1;
        };
        var _x92:go.GoUInt64 = (0 : go.GoUInt64);
        var _x93:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x83, _x80, ((_x91 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x92 = @:tmpset0 __tmp__._0;
            _x93 = @:tmpset0 __tmp__._1;
        };
        var _x94:go.GoUInt64 = (0 : go.GoUInt64);
        var _x95:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x81, _x78, ((_x93 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x94 = @:tmpset0 __tmp__._0;
            _x95 = @:tmpset0 __tmp__._1;
        };
        var _x96:go.GoUInt64 = (0 : go.GoUInt64);
        var _x97:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x79, _x76, ((_x95 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x96 = @:tmpset0 __tmp__._0;
            _x97 = @:tmpset0 __tmp__._1;
        };
        var _x98:go.GoUInt64 = (0 : go.GoUInt64);
        var _x99:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x77, _x74, ((_x97 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x98 = @:tmpset0 __tmp__._0;
            _x99 = @:tmpset0 __tmp__._1;
        };
        var _x100:go.GoUInt64 = (0 : go.GoUInt64);
        var _x101:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x75, _x72, ((_x99 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x100 = @:tmpset0 __tmp__._0;
            _x101 = @:tmpset0 __tmp__._1;
        };
        var _x102:go.GoUInt64 = (0 : go.GoUInt64);
        var _x103:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x73, _x70, ((_x101 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x102 = @:tmpset0 __tmp__._0;
            _x103 = @:tmpset0 __tmp__._1;
        };
        var _x105:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x54, _x86, (0i64 : go.GoUInt64));
            _x105 = @:tmpset0 __tmp__._1;
        };
        var _x106:go.GoUInt64 = (0 : go.GoUInt64);
        var _x107:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x56, _x88, ((_x105 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x106 = @:tmpset0 __tmp__._0;
            _x107 = @:tmpset0 __tmp__._1;
        };
        var _x108:go.GoUInt64 = (0 : go.GoUInt64);
        var _x109:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x58, _x90, ((_x107 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x108 = @:tmpset0 __tmp__._0;
            _x109 = @:tmpset0 __tmp__._1;
        };
        var _x110:go.GoUInt64 = (0 : go.GoUInt64);
        var _x111:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x60, _x92, ((_x109 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x110 = @:tmpset0 __tmp__._0;
            _x111 = @:tmpset0 __tmp__._1;
        };
        var _x112:go.GoUInt64 = (0 : go.GoUInt64);
        var _x113:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x62, _x94, ((_x111 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x112 = @:tmpset0 __tmp__._0;
            _x113 = @:tmpset0 __tmp__._1;
        };
        var _x114:go.GoUInt64 = (0 : go.GoUInt64);
        var _x115:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x64, _x96, ((_x113 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x114 = @:tmpset0 __tmp__._0;
            _x115 = @:tmpset0 __tmp__._1;
        };
        var _x116:go.GoUInt64 = (0 : go.GoUInt64);
        var _x117:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x66, _x98, ((_x115 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x116 = @:tmpset0 __tmp__._0;
            _x117 = @:tmpset0 __tmp__._1;
        };
        var _x118:go.GoUInt64 = (0 : go.GoUInt64);
        var _x119:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x68, _x100, ((_x117 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x118 = @:tmpset0 __tmp__._0;
            _x119 = @:tmpset0 __tmp__._1;
        };
        var _x120:go.GoUInt64 = (0 : go.GoUInt64);
        var _x121:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x69 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x53 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x35 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x3 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x102, ((_x119 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x120 = @:tmpset0 __tmp__._0;
            _x121 = @:tmpset0 __tmp__._1;
        };
        var _x122:go.GoUInt64 = (0 : go.GoUInt64);
        var _x123:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x106, _arg1[(2 : go.GoInt)], (0i64 : go.GoUInt64));
            _x122 = @:tmpset0 __tmp__._0;
            _x123 = @:tmpset0 __tmp__._1;
        };
        var _x124:go.GoUInt64 = (0 : go.GoUInt64);
        var _x125:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x108, (0i64 : go.GoUInt64), ((_x123 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x124 = @:tmpset0 __tmp__._0;
            _x125 = @:tmpset0 __tmp__._1;
        };
        var _x126:go.GoUInt64 = (0 : go.GoUInt64);
        var _x127:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x110, (0i64 : go.GoUInt64), ((_x125 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x126 = @:tmpset0 __tmp__._0;
            _x127 = @:tmpset0 __tmp__._1;
        };
        var _x128:go.GoUInt64 = (0 : go.GoUInt64);
        var _x129:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x112, (0i64 : go.GoUInt64), ((_x127 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x128 = @:tmpset0 __tmp__._0;
            _x129 = @:tmpset0 __tmp__._1;
        };
        var _x130:go.GoUInt64 = (0 : go.GoUInt64);
        var _x131:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x114, (0i64 : go.GoUInt64), ((_x129 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x130 = @:tmpset0 __tmp__._0;
            _x131 = @:tmpset0 __tmp__._1;
        };
        var _x132:go.GoUInt64 = (0 : go.GoUInt64);
        var _x133:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x116, (0i64 : go.GoUInt64), ((_x131 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x132 = @:tmpset0 __tmp__._0;
            _x133 = @:tmpset0 __tmp__._1;
        };
        var _x134:go.GoUInt64 = (0 : go.GoUInt64);
        var _x135:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x118, (0i64 : go.GoUInt64), ((_x133 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x134 = @:tmpset0 __tmp__._0;
            _x135 = @:tmpset0 __tmp__._1;
        };
        var _x136:go.GoUInt64 = (0 : go.GoUInt64);
        var _x137:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x120, (0i64 : go.GoUInt64), ((_x135 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x136 = @:tmpset0 __tmp__._0;
            _x137 = @:tmpset0 __tmp__._1;
        };
        var _x138:go.GoUInt64 = (0 : go.GoUInt64);
        var _x139:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x122, (511i64 : go.GoUInt64));
            _x139 = @:tmpset0 __tmp__._0;
            _x138 = @:tmpset0 __tmp__._1;
        };
        var _x140:go.GoUInt64 = (0 : go.GoUInt64);
        var _x141:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x122, (-1i64 : go.GoUInt64));
            _x141 = @:tmpset0 __tmp__._0;
            _x140 = @:tmpset0 __tmp__._1;
        };
        var _x142:go.GoUInt64 = (0 : go.GoUInt64);
        var _x143:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x122, (-1i64 : go.GoUInt64));
            _x143 = @:tmpset0 __tmp__._0;
            _x142 = @:tmpset0 __tmp__._1;
        };
        var _x144:go.GoUInt64 = (0 : go.GoUInt64);
        var _x145:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x122, (-1i64 : go.GoUInt64));
            _x145 = @:tmpset0 __tmp__._0;
            _x144 = @:tmpset0 __tmp__._1;
        };
        var _x146:go.GoUInt64 = (0 : go.GoUInt64);
        var _x147:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x122, (-1i64 : go.GoUInt64));
            _x147 = @:tmpset0 __tmp__._0;
            _x146 = @:tmpset0 __tmp__._1;
        };
        var _x148:go.GoUInt64 = (0 : go.GoUInt64);
        var _x149:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x122, (-1i64 : go.GoUInt64));
            _x149 = @:tmpset0 __tmp__._0;
            _x148 = @:tmpset0 __tmp__._1;
        };
        var _x150:go.GoUInt64 = (0 : go.GoUInt64);
        var _x151:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x122, (-1i64 : go.GoUInt64));
            _x151 = @:tmpset0 __tmp__._0;
            _x150 = @:tmpset0 __tmp__._1;
        };
        var _x152:go.GoUInt64 = (0 : go.GoUInt64);
        var _x153:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x122, (-1i64 : go.GoUInt64));
            _x153 = @:tmpset0 __tmp__._0;
            _x152 = @:tmpset0 __tmp__._1;
        };
        var _x154:go.GoUInt64 = (0 : go.GoUInt64);
        var _x155:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x122, (-1i64 : go.GoUInt64));
            _x155 = @:tmpset0 __tmp__._0;
            _x154 = @:tmpset0 __tmp__._1;
        };
        var _x156:go.GoUInt64 = (0 : go.GoUInt64);
        var _x157:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x155, _x152, (0i64 : go.GoUInt64));
            _x156 = @:tmpset0 __tmp__._0;
            _x157 = @:tmpset0 __tmp__._1;
        };
        var _x158:go.GoUInt64 = (0 : go.GoUInt64);
        var _x159:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x153, _x150, ((_x157 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x158 = @:tmpset0 __tmp__._0;
            _x159 = @:tmpset0 __tmp__._1;
        };
        var _x160:go.GoUInt64 = (0 : go.GoUInt64);
        var _x161:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x151, _x148, ((_x159 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x160 = @:tmpset0 __tmp__._0;
            _x161 = @:tmpset0 __tmp__._1;
        };
        var _x162:go.GoUInt64 = (0 : go.GoUInt64);
        var _x163:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x149, _x146, ((_x161 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x162 = @:tmpset0 __tmp__._0;
            _x163 = @:tmpset0 __tmp__._1;
        };
        var _x164:go.GoUInt64 = (0 : go.GoUInt64);
        var _x165:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x147, _x144, ((_x163 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x164 = @:tmpset0 __tmp__._0;
            _x165 = @:tmpset0 __tmp__._1;
        };
        var _x166:go.GoUInt64 = (0 : go.GoUInt64);
        var _x167:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x145, _x142, ((_x165 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x166 = @:tmpset0 __tmp__._0;
            _x167 = @:tmpset0 __tmp__._1;
        };
        var _x168:go.GoUInt64 = (0 : go.GoUInt64);
        var _x169:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x143, _x140, ((_x167 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x168 = @:tmpset0 __tmp__._0;
            _x169 = @:tmpset0 __tmp__._1;
        };
        var _x170:go.GoUInt64 = (0 : go.GoUInt64);
        var _x171:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x141, _x138, ((_x169 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x170 = @:tmpset0 __tmp__._0;
            _x171 = @:tmpset0 __tmp__._1;
        };
        var _x173:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x122, _x154, (0i64 : go.GoUInt64));
            _x173 = @:tmpset0 __tmp__._1;
        };
        var _x174:go.GoUInt64 = (0 : go.GoUInt64);
        var _x175:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x124, _x156, ((_x173 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x174 = @:tmpset0 __tmp__._0;
            _x175 = @:tmpset0 __tmp__._1;
        };
        var _x176:go.GoUInt64 = (0 : go.GoUInt64);
        var _x177:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x126, _x158, ((_x175 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x176 = @:tmpset0 __tmp__._0;
            _x177 = @:tmpset0 __tmp__._1;
        };
        var _x178:go.GoUInt64 = (0 : go.GoUInt64);
        var _x179:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x128, _x160, ((_x177 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x178 = @:tmpset0 __tmp__._0;
            _x179 = @:tmpset0 __tmp__._1;
        };
        var _x180:go.GoUInt64 = (0 : go.GoUInt64);
        var _x181:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x130, _x162, ((_x179 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x180 = @:tmpset0 __tmp__._0;
            _x181 = @:tmpset0 __tmp__._1;
        };
        var _x182:go.GoUInt64 = (0 : go.GoUInt64);
        var _x183:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x132, _x164, ((_x181 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x182 = @:tmpset0 __tmp__._0;
            _x183 = @:tmpset0 __tmp__._1;
        };
        var _x184:go.GoUInt64 = (0 : go.GoUInt64);
        var _x185:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x134, _x166, ((_x183 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x184 = @:tmpset0 __tmp__._0;
            _x185 = @:tmpset0 __tmp__._1;
        };
        var _x186:go.GoUInt64 = (0 : go.GoUInt64);
        var _x187:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x136, _x168, ((_x185 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x186 = @:tmpset0 __tmp__._0;
            _x187 = @:tmpset0 __tmp__._1;
        };
        var _x188:go.GoUInt64 = (0 : go.GoUInt64);
        var _x189:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x137 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x121 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x103 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x71 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x170, ((_x187 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x188 = @:tmpset0 __tmp__._0;
            _x189 = @:tmpset0 __tmp__._1;
        };
        var _x190:go.GoUInt64 = (0 : go.GoUInt64);
        var _x191:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x174, _arg1[(3 : go.GoInt)], (0i64 : go.GoUInt64));
            _x190 = @:tmpset0 __tmp__._0;
            _x191 = @:tmpset0 __tmp__._1;
        };
        var _x192:go.GoUInt64 = (0 : go.GoUInt64);
        var _x193:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x176, (0i64 : go.GoUInt64), ((_x191 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x192 = @:tmpset0 __tmp__._0;
            _x193 = @:tmpset0 __tmp__._1;
        };
        var _x194:go.GoUInt64 = (0 : go.GoUInt64);
        var _x195:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x178, (0i64 : go.GoUInt64), ((_x193 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x194 = @:tmpset0 __tmp__._0;
            _x195 = @:tmpset0 __tmp__._1;
        };
        var _x196:go.GoUInt64 = (0 : go.GoUInt64);
        var _x197:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x180, (0i64 : go.GoUInt64), ((_x195 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x196 = @:tmpset0 __tmp__._0;
            _x197 = @:tmpset0 __tmp__._1;
        };
        var _x198:go.GoUInt64 = (0 : go.GoUInt64);
        var _x199:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x182, (0i64 : go.GoUInt64), ((_x197 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x198 = @:tmpset0 __tmp__._0;
            _x199 = @:tmpset0 __tmp__._1;
        };
        var _x200:go.GoUInt64 = (0 : go.GoUInt64);
        var _x201:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x184, (0i64 : go.GoUInt64), ((_x199 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x200 = @:tmpset0 __tmp__._0;
            _x201 = @:tmpset0 __tmp__._1;
        };
        var _x202:go.GoUInt64 = (0 : go.GoUInt64);
        var _x203:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x186, (0i64 : go.GoUInt64), ((_x201 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x202 = @:tmpset0 __tmp__._0;
            _x203 = @:tmpset0 __tmp__._1;
        };
        var _x204:go.GoUInt64 = (0 : go.GoUInt64);
        var _x205:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x188, (0i64 : go.GoUInt64), ((_x203 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x204 = @:tmpset0 __tmp__._0;
            _x205 = @:tmpset0 __tmp__._1;
        };
        var _x206:go.GoUInt64 = (0 : go.GoUInt64);
        var _x207:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x190, (511i64 : go.GoUInt64));
            _x207 = @:tmpset0 __tmp__._0;
            _x206 = @:tmpset0 __tmp__._1;
        };
        var _x208:go.GoUInt64 = (0 : go.GoUInt64);
        var _x209:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x190, (-1i64 : go.GoUInt64));
            _x209 = @:tmpset0 __tmp__._0;
            _x208 = @:tmpset0 __tmp__._1;
        };
        var _x210:go.GoUInt64 = (0 : go.GoUInt64);
        var _x211:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x190, (-1i64 : go.GoUInt64));
            _x211 = @:tmpset0 __tmp__._0;
            _x210 = @:tmpset0 __tmp__._1;
        };
        var _x212:go.GoUInt64 = (0 : go.GoUInt64);
        var _x213:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x190, (-1i64 : go.GoUInt64));
            _x213 = @:tmpset0 __tmp__._0;
            _x212 = @:tmpset0 __tmp__._1;
        };
        var _x214:go.GoUInt64 = (0 : go.GoUInt64);
        var _x215:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x190, (-1i64 : go.GoUInt64));
            _x215 = @:tmpset0 __tmp__._0;
            _x214 = @:tmpset0 __tmp__._1;
        };
        var _x216:go.GoUInt64 = (0 : go.GoUInt64);
        var _x217:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x190, (-1i64 : go.GoUInt64));
            _x217 = @:tmpset0 __tmp__._0;
            _x216 = @:tmpset0 __tmp__._1;
        };
        var _x218:go.GoUInt64 = (0 : go.GoUInt64);
        var _x219:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x190, (-1i64 : go.GoUInt64));
            _x219 = @:tmpset0 __tmp__._0;
            _x218 = @:tmpset0 __tmp__._1;
        };
        var _x220:go.GoUInt64 = (0 : go.GoUInt64);
        var _x221:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x190, (-1i64 : go.GoUInt64));
            _x221 = @:tmpset0 __tmp__._0;
            _x220 = @:tmpset0 __tmp__._1;
        };
        var _x222:go.GoUInt64 = (0 : go.GoUInt64);
        var _x223:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x190, (-1i64 : go.GoUInt64));
            _x223 = @:tmpset0 __tmp__._0;
            _x222 = @:tmpset0 __tmp__._1;
        };
        var _x224:go.GoUInt64 = (0 : go.GoUInt64);
        var _x225:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x223, _x220, (0i64 : go.GoUInt64));
            _x224 = @:tmpset0 __tmp__._0;
            _x225 = @:tmpset0 __tmp__._1;
        };
        var _x226:go.GoUInt64 = (0 : go.GoUInt64);
        var _x227:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x221, _x218, ((_x225 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x226 = @:tmpset0 __tmp__._0;
            _x227 = @:tmpset0 __tmp__._1;
        };
        var _x228:go.GoUInt64 = (0 : go.GoUInt64);
        var _x229:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x219, _x216, ((_x227 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x228 = @:tmpset0 __tmp__._0;
            _x229 = @:tmpset0 __tmp__._1;
        };
        var _x230:go.GoUInt64 = (0 : go.GoUInt64);
        var _x231:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x217, _x214, ((_x229 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x230 = @:tmpset0 __tmp__._0;
            _x231 = @:tmpset0 __tmp__._1;
        };
        var _x232:go.GoUInt64 = (0 : go.GoUInt64);
        var _x233:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x215, _x212, ((_x231 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x232 = @:tmpset0 __tmp__._0;
            _x233 = @:tmpset0 __tmp__._1;
        };
        var _x234:go.GoUInt64 = (0 : go.GoUInt64);
        var _x235:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x213, _x210, ((_x233 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x234 = @:tmpset0 __tmp__._0;
            _x235 = @:tmpset0 __tmp__._1;
        };
        var _x236:go.GoUInt64 = (0 : go.GoUInt64);
        var _x237:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x211, _x208, ((_x235 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x236 = @:tmpset0 __tmp__._0;
            _x237 = @:tmpset0 __tmp__._1;
        };
        var _x238:go.GoUInt64 = (0 : go.GoUInt64);
        var _x239:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x209, _x206, ((_x237 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x238 = @:tmpset0 __tmp__._0;
            _x239 = @:tmpset0 __tmp__._1;
        };
        var _x241:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x190, _x222, (0i64 : go.GoUInt64));
            _x241 = @:tmpset0 __tmp__._1;
        };
        var _x242:go.GoUInt64 = (0 : go.GoUInt64);
        var _x243:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x192, _x224, ((_x241 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x242 = @:tmpset0 __tmp__._0;
            _x243 = @:tmpset0 __tmp__._1;
        };
        var _x244:go.GoUInt64 = (0 : go.GoUInt64);
        var _x245:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x194, _x226, ((_x243 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x244 = @:tmpset0 __tmp__._0;
            _x245 = @:tmpset0 __tmp__._1;
        };
        var _x246:go.GoUInt64 = (0 : go.GoUInt64);
        var _x247:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x196, _x228, ((_x245 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x246 = @:tmpset0 __tmp__._0;
            _x247 = @:tmpset0 __tmp__._1;
        };
        var _x248:go.GoUInt64 = (0 : go.GoUInt64);
        var _x249:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x198, _x230, ((_x247 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x248 = @:tmpset0 __tmp__._0;
            _x249 = @:tmpset0 __tmp__._1;
        };
        var _x250:go.GoUInt64 = (0 : go.GoUInt64);
        var _x251:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x200, _x232, ((_x249 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x250 = @:tmpset0 __tmp__._0;
            _x251 = @:tmpset0 __tmp__._1;
        };
        var _x252:go.GoUInt64 = (0 : go.GoUInt64);
        var _x253:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x202, _x234, ((_x251 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x252 = @:tmpset0 __tmp__._0;
            _x253 = @:tmpset0 __tmp__._1;
        };
        var _x254:go.GoUInt64 = (0 : go.GoUInt64);
        var _x255:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x204, _x236, ((_x253 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x254 = @:tmpset0 __tmp__._0;
            _x255 = @:tmpset0 __tmp__._1;
        };
        var _x256:go.GoUInt64 = (0 : go.GoUInt64);
        var _x257:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x205 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x189 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x171 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x139 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x238, ((_x255 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x256 = @:tmpset0 __tmp__._0;
            _x257 = @:tmpset0 __tmp__._1;
        };
        var _x258:go.GoUInt64 = (0 : go.GoUInt64);
        var _x259:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x242, _arg1[(4 : go.GoInt)], (0i64 : go.GoUInt64));
            _x258 = @:tmpset0 __tmp__._0;
            _x259 = @:tmpset0 __tmp__._1;
        };
        var _x260:go.GoUInt64 = (0 : go.GoUInt64);
        var _x261:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x244, (0i64 : go.GoUInt64), ((_x259 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x260 = @:tmpset0 __tmp__._0;
            _x261 = @:tmpset0 __tmp__._1;
        };
        var _x262:go.GoUInt64 = (0 : go.GoUInt64);
        var _x263:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x246, (0i64 : go.GoUInt64), ((_x261 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x262 = @:tmpset0 __tmp__._0;
            _x263 = @:tmpset0 __tmp__._1;
        };
        var _x264:go.GoUInt64 = (0 : go.GoUInt64);
        var _x265:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x248, (0i64 : go.GoUInt64), ((_x263 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x264 = @:tmpset0 __tmp__._0;
            _x265 = @:tmpset0 __tmp__._1;
        };
        var _x266:go.GoUInt64 = (0 : go.GoUInt64);
        var _x267:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x250, (0i64 : go.GoUInt64), ((_x265 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x266 = @:tmpset0 __tmp__._0;
            _x267 = @:tmpset0 __tmp__._1;
        };
        var _x268:go.GoUInt64 = (0 : go.GoUInt64);
        var _x269:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x252, (0i64 : go.GoUInt64), ((_x267 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x268 = @:tmpset0 __tmp__._0;
            _x269 = @:tmpset0 __tmp__._1;
        };
        var _x270:go.GoUInt64 = (0 : go.GoUInt64);
        var _x271:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x254, (0i64 : go.GoUInt64), ((_x269 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x270 = @:tmpset0 __tmp__._0;
            _x271 = @:tmpset0 __tmp__._1;
        };
        var _x272:go.GoUInt64 = (0 : go.GoUInt64);
        var _x273:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x256, (0i64 : go.GoUInt64), ((_x271 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x272 = @:tmpset0 __tmp__._0;
            _x273 = @:tmpset0 __tmp__._1;
        };
        var _x274:go.GoUInt64 = (0 : go.GoUInt64);
        var _x275:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x258, (511i64 : go.GoUInt64));
            _x275 = @:tmpset0 __tmp__._0;
            _x274 = @:tmpset0 __tmp__._1;
        };
        var _x276:go.GoUInt64 = (0 : go.GoUInt64);
        var _x277:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x258, (-1i64 : go.GoUInt64));
            _x277 = @:tmpset0 __tmp__._0;
            _x276 = @:tmpset0 __tmp__._1;
        };
        var _x278:go.GoUInt64 = (0 : go.GoUInt64);
        var _x279:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x258, (-1i64 : go.GoUInt64));
            _x279 = @:tmpset0 __tmp__._0;
            _x278 = @:tmpset0 __tmp__._1;
        };
        var _x280:go.GoUInt64 = (0 : go.GoUInt64);
        var _x281:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x258, (-1i64 : go.GoUInt64));
            _x281 = @:tmpset0 __tmp__._0;
            _x280 = @:tmpset0 __tmp__._1;
        };
        var _x282:go.GoUInt64 = (0 : go.GoUInt64);
        var _x283:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x258, (-1i64 : go.GoUInt64));
            _x283 = @:tmpset0 __tmp__._0;
            _x282 = @:tmpset0 __tmp__._1;
        };
        var _x284:go.GoUInt64 = (0 : go.GoUInt64);
        var _x285:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x258, (-1i64 : go.GoUInt64));
            _x285 = @:tmpset0 __tmp__._0;
            _x284 = @:tmpset0 __tmp__._1;
        };
        var _x286:go.GoUInt64 = (0 : go.GoUInt64);
        var _x287:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x258, (-1i64 : go.GoUInt64));
            _x287 = @:tmpset0 __tmp__._0;
            _x286 = @:tmpset0 __tmp__._1;
        };
        var _x288:go.GoUInt64 = (0 : go.GoUInt64);
        var _x289:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x258, (-1i64 : go.GoUInt64));
            _x289 = @:tmpset0 __tmp__._0;
            _x288 = @:tmpset0 __tmp__._1;
        };
        var _x290:go.GoUInt64 = (0 : go.GoUInt64);
        var _x291:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x258, (-1i64 : go.GoUInt64));
            _x291 = @:tmpset0 __tmp__._0;
            _x290 = @:tmpset0 __tmp__._1;
        };
        var _x292:go.GoUInt64 = (0 : go.GoUInt64);
        var _x293:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x291, _x288, (0i64 : go.GoUInt64));
            _x292 = @:tmpset0 __tmp__._0;
            _x293 = @:tmpset0 __tmp__._1;
        };
        var _x294:go.GoUInt64 = (0 : go.GoUInt64);
        var _x295:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x289, _x286, ((_x293 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x294 = @:tmpset0 __tmp__._0;
            _x295 = @:tmpset0 __tmp__._1;
        };
        var _x296:go.GoUInt64 = (0 : go.GoUInt64);
        var _x297:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x287, _x284, ((_x295 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x296 = @:tmpset0 __tmp__._0;
            _x297 = @:tmpset0 __tmp__._1;
        };
        var _x298:go.GoUInt64 = (0 : go.GoUInt64);
        var _x299:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x285, _x282, ((_x297 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x298 = @:tmpset0 __tmp__._0;
            _x299 = @:tmpset0 __tmp__._1;
        };
        var _x300:go.GoUInt64 = (0 : go.GoUInt64);
        var _x301:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x283, _x280, ((_x299 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x300 = @:tmpset0 __tmp__._0;
            _x301 = @:tmpset0 __tmp__._1;
        };
        var _x302:go.GoUInt64 = (0 : go.GoUInt64);
        var _x303:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x281, _x278, ((_x301 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x302 = @:tmpset0 __tmp__._0;
            _x303 = @:tmpset0 __tmp__._1;
        };
        var _x304:go.GoUInt64 = (0 : go.GoUInt64);
        var _x305:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x279, _x276, ((_x303 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x304 = @:tmpset0 __tmp__._0;
            _x305 = @:tmpset0 __tmp__._1;
        };
        var _x306:go.GoUInt64 = (0 : go.GoUInt64);
        var _x307:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x277, _x274, ((_x305 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x306 = @:tmpset0 __tmp__._0;
            _x307 = @:tmpset0 __tmp__._1;
        };
        var _x309:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x258, _x290, (0i64 : go.GoUInt64));
            _x309 = @:tmpset0 __tmp__._1;
        };
        var _x310:go.GoUInt64 = (0 : go.GoUInt64);
        var _x311:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x260, _x292, ((_x309 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x310 = @:tmpset0 __tmp__._0;
            _x311 = @:tmpset0 __tmp__._1;
        };
        var _x312:go.GoUInt64 = (0 : go.GoUInt64);
        var _x313:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x262, _x294, ((_x311 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x312 = @:tmpset0 __tmp__._0;
            _x313 = @:tmpset0 __tmp__._1;
        };
        var _x314:go.GoUInt64 = (0 : go.GoUInt64);
        var _x315:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x264, _x296, ((_x313 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x314 = @:tmpset0 __tmp__._0;
            _x315 = @:tmpset0 __tmp__._1;
        };
        var _x316:go.GoUInt64 = (0 : go.GoUInt64);
        var _x317:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x266, _x298, ((_x315 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x316 = @:tmpset0 __tmp__._0;
            _x317 = @:tmpset0 __tmp__._1;
        };
        var _x318:go.GoUInt64 = (0 : go.GoUInt64);
        var _x319:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x268, _x300, ((_x317 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x318 = @:tmpset0 __tmp__._0;
            _x319 = @:tmpset0 __tmp__._1;
        };
        var _x320:go.GoUInt64 = (0 : go.GoUInt64);
        var _x321:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x270, _x302, ((_x319 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x320 = @:tmpset0 __tmp__._0;
            _x321 = @:tmpset0 __tmp__._1;
        };
        var _x322:go.GoUInt64 = (0 : go.GoUInt64);
        var _x323:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x272, _x304, ((_x321 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x322 = @:tmpset0 __tmp__._0;
            _x323 = @:tmpset0 __tmp__._1;
        };
        var _x324:go.GoUInt64 = (0 : go.GoUInt64);
        var _x325:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x273 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x257 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x239 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x207 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x306, ((_x323 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x324 = @:tmpset0 __tmp__._0;
            _x325 = @:tmpset0 __tmp__._1;
        };
        var _x326:go.GoUInt64 = (0 : go.GoUInt64);
        var _x327:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x310, _arg1[(5 : go.GoInt)], (0i64 : go.GoUInt64));
            _x326 = @:tmpset0 __tmp__._0;
            _x327 = @:tmpset0 __tmp__._1;
        };
        var _x328:go.GoUInt64 = (0 : go.GoUInt64);
        var _x329:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x312, (0i64 : go.GoUInt64), ((_x327 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x328 = @:tmpset0 __tmp__._0;
            _x329 = @:tmpset0 __tmp__._1;
        };
        var _x330:go.GoUInt64 = (0 : go.GoUInt64);
        var _x331:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x314, (0i64 : go.GoUInt64), ((_x329 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x330 = @:tmpset0 __tmp__._0;
            _x331 = @:tmpset0 __tmp__._1;
        };
        var _x332:go.GoUInt64 = (0 : go.GoUInt64);
        var _x333:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x316, (0i64 : go.GoUInt64), ((_x331 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x332 = @:tmpset0 __tmp__._0;
            _x333 = @:tmpset0 __tmp__._1;
        };
        var _x334:go.GoUInt64 = (0 : go.GoUInt64);
        var _x335:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x318, (0i64 : go.GoUInt64), ((_x333 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x334 = @:tmpset0 __tmp__._0;
            _x335 = @:tmpset0 __tmp__._1;
        };
        var _x336:go.GoUInt64 = (0 : go.GoUInt64);
        var _x337:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x320, (0i64 : go.GoUInt64), ((_x335 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x336 = @:tmpset0 __tmp__._0;
            _x337 = @:tmpset0 __tmp__._1;
        };
        var _x338:go.GoUInt64 = (0 : go.GoUInt64);
        var _x339:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x322, (0i64 : go.GoUInt64), ((_x337 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x338 = @:tmpset0 __tmp__._0;
            _x339 = @:tmpset0 __tmp__._1;
        };
        var _x340:go.GoUInt64 = (0 : go.GoUInt64);
        var _x341:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x324, (0i64 : go.GoUInt64), ((_x339 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x340 = @:tmpset0 __tmp__._0;
            _x341 = @:tmpset0 __tmp__._1;
        };
        var _x342:go.GoUInt64 = (0 : go.GoUInt64);
        var _x343:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x326, (511i64 : go.GoUInt64));
            _x343 = @:tmpset0 __tmp__._0;
            _x342 = @:tmpset0 __tmp__._1;
        };
        var _x344:go.GoUInt64 = (0 : go.GoUInt64);
        var _x345:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x326, (-1i64 : go.GoUInt64));
            _x345 = @:tmpset0 __tmp__._0;
            _x344 = @:tmpset0 __tmp__._1;
        };
        var _x346:go.GoUInt64 = (0 : go.GoUInt64);
        var _x347:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x326, (-1i64 : go.GoUInt64));
            _x347 = @:tmpset0 __tmp__._0;
            _x346 = @:tmpset0 __tmp__._1;
        };
        var _x348:go.GoUInt64 = (0 : go.GoUInt64);
        var _x349:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x326, (-1i64 : go.GoUInt64));
            _x349 = @:tmpset0 __tmp__._0;
            _x348 = @:tmpset0 __tmp__._1;
        };
        var _x350:go.GoUInt64 = (0 : go.GoUInt64);
        var _x351:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x326, (-1i64 : go.GoUInt64));
            _x351 = @:tmpset0 __tmp__._0;
            _x350 = @:tmpset0 __tmp__._1;
        };
        var _x352:go.GoUInt64 = (0 : go.GoUInt64);
        var _x353:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x326, (-1i64 : go.GoUInt64));
            _x353 = @:tmpset0 __tmp__._0;
            _x352 = @:tmpset0 __tmp__._1;
        };
        var _x354:go.GoUInt64 = (0 : go.GoUInt64);
        var _x355:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x326, (-1i64 : go.GoUInt64));
            _x355 = @:tmpset0 __tmp__._0;
            _x354 = @:tmpset0 __tmp__._1;
        };
        var _x356:go.GoUInt64 = (0 : go.GoUInt64);
        var _x357:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x326, (-1i64 : go.GoUInt64));
            _x357 = @:tmpset0 __tmp__._0;
            _x356 = @:tmpset0 __tmp__._1;
        };
        var _x358:go.GoUInt64 = (0 : go.GoUInt64);
        var _x359:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x326, (-1i64 : go.GoUInt64));
            _x359 = @:tmpset0 __tmp__._0;
            _x358 = @:tmpset0 __tmp__._1;
        };
        var _x360:go.GoUInt64 = (0 : go.GoUInt64);
        var _x361:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x359, _x356, (0i64 : go.GoUInt64));
            _x360 = @:tmpset0 __tmp__._0;
            _x361 = @:tmpset0 __tmp__._1;
        };
        var _x362:go.GoUInt64 = (0 : go.GoUInt64);
        var _x363:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x357, _x354, ((_x361 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x362 = @:tmpset0 __tmp__._0;
            _x363 = @:tmpset0 __tmp__._1;
        };
        var _x364:go.GoUInt64 = (0 : go.GoUInt64);
        var _x365:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x355, _x352, ((_x363 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x364 = @:tmpset0 __tmp__._0;
            _x365 = @:tmpset0 __tmp__._1;
        };
        var _x366:go.GoUInt64 = (0 : go.GoUInt64);
        var _x367:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x353, _x350, ((_x365 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x366 = @:tmpset0 __tmp__._0;
            _x367 = @:tmpset0 __tmp__._1;
        };
        var _x368:go.GoUInt64 = (0 : go.GoUInt64);
        var _x369:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x351, _x348, ((_x367 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x368 = @:tmpset0 __tmp__._0;
            _x369 = @:tmpset0 __tmp__._1;
        };
        var _x370:go.GoUInt64 = (0 : go.GoUInt64);
        var _x371:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x349, _x346, ((_x369 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x370 = @:tmpset0 __tmp__._0;
            _x371 = @:tmpset0 __tmp__._1;
        };
        var _x372:go.GoUInt64 = (0 : go.GoUInt64);
        var _x373:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x347, _x344, ((_x371 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x372 = @:tmpset0 __tmp__._0;
            _x373 = @:tmpset0 __tmp__._1;
        };
        var _x374:go.GoUInt64 = (0 : go.GoUInt64);
        var _x375:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x345, _x342, ((_x373 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x374 = @:tmpset0 __tmp__._0;
            _x375 = @:tmpset0 __tmp__._1;
        };
        var _x377:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x326, _x358, (0i64 : go.GoUInt64));
            _x377 = @:tmpset0 __tmp__._1;
        };
        var _x378:go.GoUInt64 = (0 : go.GoUInt64);
        var _x379:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x328, _x360, ((_x377 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x378 = @:tmpset0 __tmp__._0;
            _x379 = @:tmpset0 __tmp__._1;
        };
        var _x380:go.GoUInt64 = (0 : go.GoUInt64);
        var _x381:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x330, _x362, ((_x379 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x380 = @:tmpset0 __tmp__._0;
            _x381 = @:tmpset0 __tmp__._1;
        };
        var _x382:go.GoUInt64 = (0 : go.GoUInt64);
        var _x383:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x332, _x364, ((_x381 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x382 = @:tmpset0 __tmp__._0;
            _x383 = @:tmpset0 __tmp__._1;
        };
        var _x384:go.GoUInt64 = (0 : go.GoUInt64);
        var _x385:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x334, _x366, ((_x383 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x384 = @:tmpset0 __tmp__._0;
            _x385 = @:tmpset0 __tmp__._1;
        };
        var _x386:go.GoUInt64 = (0 : go.GoUInt64);
        var _x387:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x336, _x368, ((_x385 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x386 = @:tmpset0 __tmp__._0;
            _x387 = @:tmpset0 __tmp__._1;
        };
        var _x388:go.GoUInt64 = (0 : go.GoUInt64);
        var _x389:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x338, _x370, ((_x387 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x388 = @:tmpset0 __tmp__._0;
            _x389 = @:tmpset0 __tmp__._1;
        };
        var _x390:go.GoUInt64 = (0 : go.GoUInt64);
        var _x391:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x340, _x372, ((_x389 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x390 = @:tmpset0 __tmp__._0;
            _x391 = @:tmpset0 __tmp__._1;
        };
        var _x392:go.GoUInt64 = (0 : go.GoUInt64);
        var _x393:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x341 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x325 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x307 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x275 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x374, ((_x391 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x392 = @:tmpset0 __tmp__._0;
            _x393 = @:tmpset0 __tmp__._1;
        };
        var _x394:go.GoUInt64 = (0 : go.GoUInt64);
        var _x395:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x378, _arg1[(6 : go.GoInt)], (0i64 : go.GoUInt64));
            _x394 = @:tmpset0 __tmp__._0;
            _x395 = @:tmpset0 __tmp__._1;
        };
        var _x396:go.GoUInt64 = (0 : go.GoUInt64);
        var _x397:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x380, (0i64 : go.GoUInt64), ((_x395 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x396 = @:tmpset0 __tmp__._0;
            _x397 = @:tmpset0 __tmp__._1;
        };
        var _x398:go.GoUInt64 = (0 : go.GoUInt64);
        var _x399:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x382, (0i64 : go.GoUInt64), ((_x397 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x398 = @:tmpset0 __tmp__._0;
            _x399 = @:tmpset0 __tmp__._1;
        };
        var _x400:go.GoUInt64 = (0 : go.GoUInt64);
        var _x401:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x384, (0i64 : go.GoUInt64), ((_x399 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x400 = @:tmpset0 __tmp__._0;
            _x401 = @:tmpset0 __tmp__._1;
        };
        var _x402:go.GoUInt64 = (0 : go.GoUInt64);
        var _x403:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x386, (0i64 : go.GoUInt64), ((_x401 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x402 = @:tmpset0 __tmp__._0;
            _x403 = @:tmpset0 __tmp__._1;
        };
        var _x404:go.GoUInt64 = (0 : go.GoUInt64);
        var _x405:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x388, (0i64 : go.GoUInt64), ((_x403 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x404 = @:tmpset0 __tmp__._0;
            _x405 = @:tmpset0 __tmp__._1;
        };
        var _x406:go.GoUInt64 = (0 : go.GoUInt64);
        var _x407:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x390, (0i64 : go.GoUInt64), ((_x405 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x406 = @:tmpset0 __tmp__._0;
            _x407 = @:tmpset0 __tmp__._1;
        };
        var _x408:go.GoUInt64 = (0 : go.GoUInt64);
        var _x409:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x392, (0i64 : go.GoUInt64), ((_x407 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x408 = @:tmpset0 __tmp__._0;
            _x409 = @:tmpset0 __tmp__._1;
        };
        var _x410:go.GoUInt64 = (0 : go.GoUInt64);
        var _x411:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x394, (511i64 : go.GoUInt64));
            _x411 = @:tmpset0 __tmp__._0;
            _x410 = @:tmpset0 __tmp__._1;
        };
        var _x412:go.GoUInt64 = (0 : go.GoUInt64);
        var _x413:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x394, (-1i64 : go.GoUInt64));
            _x413 = @:tmpset0 __tmp__._0;
            _x412 = @:tmpset0 __tmp__._1;
        };
        var _x414:go.GoUInt64 = (0 : go.GoUInt64);
        var _x415:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x394, (-1i64 : go.GoUInt64));
            _x415 = @:tmpset0 __tmp__._0;
            _x414 = @:tmpset0 __tmp__._1;
        };
        var _x416:go.GoUInt64 = (0 : go.GoUInt64);
        var _x417:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x394, (-1i64 : go.GoUInt64));
            _x417 = @:tmpset0 __tmp__._0;
            _x416 = @:tmpset0 __tmp__._1;
        };
        var _x418:go.GoUInt64 = (0 : go.GoUInt64);
        var _x419:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x394, (-1i64 : go.GoUInt64));
            _x419 = @:tmpset0 __tmp__._0;
            _x418 = @:tmpset0 __tmp__._1;
        };
        var _x420:go.GoUInt64 = (0 : go.GoUInt64);
        var _x421:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x394, (-1i64 : go.GoUInt64));
            _x421 = @:tmpset0 __tmp__._0;
            _x420 = @:tmpset0 __tmp__._1;
        };
        var _x422:go.GoUInt64 = (0 : go.GoUInt64);
        var _x423:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x394, (-1i64 : go.GoUInt64));
            _x423 = @:tmpset0 __tmp__._0;
            _x422 = @:tmpset0 __tmp__._1;
        };
        var _x424:go.GoUInt64 = (0 : go.GoUInt64);
        var _x425:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x394, (-1i64 : go.GoUInt64));
            _x425 = @:tmpset0 __tmp__._0;
            _x424 = @:tmpset0 __tmp__._1;
        };
        var _x426:go.GoUInt64 = (0 : go.GoUInt64);
        var _x427:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x394, (-1i64 : go.GoUInt64));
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
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x425, _x422, ((_x429 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x430 = @:tmpset0 __tmp__._0;
            _x431 = @:tmpset0 __tmp__._1;
        };
        var _x432:go.GoUInt64 = (0 : go.GoUInt64);
        var _x433:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x423, _x420, ((_x431 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x432 = @:tmpset0 __tmp__._0;
            _x433 = @:tmpset0 __tmp__._1;
        };
        var _x434:go.GoUInt64 = (0 : go.GoUInt64);
        var _x435:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x421, _x418, ((_x433 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x434 = @:tmpset0 __tmp__._0;
            _x435 = @:tmpset0 __tmp__._1;
        };
        var _x436:go.GoUInt64 = (0 : go.GoUInt64);
        var _x437:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x419, _x416, ((_x435 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x436 = @:tmpset0 __tmp__._0;
            _x437 = @:tmpset0 __tmp__._1;
        };
        var _x438:go.GoUInt64 = (0 : go.GoUInt64);
        var _x439:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x417, _x414, ((_x437 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x438 = @:tmpset0 __tmp__._0;
            _x439 = @:tmpset0 __tmp__._1;
        };
        var _x440:go.GoUInt64 = (0 : go.GoUInt64);
        var _x441:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x415, _x412, ((_x439 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x440 = @:tmpset0 __tmp__._0;
            _x441 = @:tmpset0 __tmp__._1;
        };
        var _x442:go.GoUInt64 = (0 : go.GoUInt64);
        var _x443:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x413, _x410, ((_x441 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x442 = @:tmpset0 __tmp__._0;
            _x443 = @:tmpset0 __tmp__._1;
        };
        var _x445:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x394, _x426, (0i64 : go.GoUInt64));
            _x445 = @:tmpset0 __tmp__._1;
        };
        var _x446:go.GoUInt64 = (0 : go.GoUInt64);
        var _x447:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x396, _x428, ((_x445 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x446 = @:tmpset0 __tmp__._0;
            _x447 = @:tmpset0 __tmp__._1;
        };
        var _x448:go.GoUInt64 = (0 : go.GoUInt64);
        var _x449:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x398, _x430, ((_x447 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x448 = @:tmpset0 __tmp__._0;
            _x449 = @:tmpset0 __tmp__._1;
        };
        var _x450:go.GoUInt64 = (0 : go.GoUInt64);
        var _x451:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x400, _x432, ((_x449 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x450 = @:tmpset0 __tmp__._0;
            _x451 = @:tmpset0 __tmp__._1;
        };
        var _x452:go.GoUInt64 = (0 : go.GoUInt64);
        var _x453:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x402, _x434, ((_x451 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x452 = @:tmpset0 __tmp__._0;
            _x453 = @:tmpset0 __tmp__._1;
        };
        var _x454:go.GoUInt64 = (0 : go.GoUInt64);
        var _x455:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x404, _x436, ((_x453 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x454 = @:tmpset0 __tmp__._0;
            _x455 = @:tmpset0 __tmp__._1;
        };
        var _x456:go.GoUInt64 = (0 : go.GoUInt64);
        var _x457:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x406, _x438, ((_x455 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x456 = @:tmpset0 __tmp__._0;
            _x457 = @:tmpset0 __tmp__._1;
        };
        var _x458:go.GoUInt64 = (0 : go.GoUInt64);
        var _x459:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x408, _x440, ((_x457 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x458 = @:tmpset0 __tmp__._0;
            _x459 = @:tmpset0 __tmp__._1;
        };
        var _x460:go.GoUInt64 = (0 : go.GoUInt64);
        var _x461:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x409 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x393 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x375 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x343 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x442, ((_x459 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x460 = @:tmpset0 __tmp__._0;
            _x461 = @:tmpset0 __tmp__._1;
        };
        var _x462:go.GoUInt64 = (0 : go.GoUInt64);
        var _x463:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x446, _arg1[(7 : go.GoInt)], (0i64 : go.GoUInt64));
            _x462 = @:tmpset0 __tmp__._0;
            _x463 = @:tmpset0 __tmp__._1;
        };
        var _x464:go.GoUInt64 = (0 : go.GoUInt64);
        var _x465:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x448, (0i64 : go.GoUInt64), ((_x463 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x464 = @:tmpset0 __tmp__._0;
            _x465 = @:tmpset0 __tmp__._1;
        };
        var _x466:go.GoUInt64 = (0 : go.GoUInt64);
        var _x467:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x450, (0i64 : go.GoUInt64), ((_x465 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x466 = @:tmpset0 __tmp__._0;
            _x467 = @:tmpset0 __tmp__._1;
        };
        var _x468:go.GoUInt64 = (0 : go.GoUInt64);
        var _x469:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x452, (0i64 : go.GoUInt64), ((_x467 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x468 = @:tmpset0 __tmp__._0;
            _x469 = @:tmpset0 __tmp__._1;
        };
        var _x470:go.GoUInt64 = (0 : go.GoUInt64);
        var _x471:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x454, (0i64 : go.GoUInt64), ((_x469 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x470 = @:tmpset0 __tmp__._0;
            _x471 = @:tmpset0 __tmp__._1;
        };
        var _x472:go.GoUInt64 = (0 : go.GoUInt64);
        var _x473:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x456, (0i64 : go.GoUInt64), ((_x471 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x472 = @:tmpset0 __tmp__._0;
            _x473 = @:tmpset0 __tmp__._1;
        };
        var _x474:go.GoUInt64 = (0 : go.GoUInt64);
        var _x475:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x458, (0i64 : go.GoUInt64), ((_x473 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x474 = @:tmpset0 __tmp__._0;
            _x475 = @:tmpset0 __tmp__._1;
        };
        var _x476:go.GoUInt64 = (0 : go.GoUInt64);
        var _x477:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x460, (0i64 : go.GoUInt64), ((_x475 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x476 = @:tmpset0 __tmp__._0;
            _x477 = @:tmpset0 __tmp__._1;
        };
        var _x478:go.GoUInt64 = (0 : go.GoUInt64);
        var _x479:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x462, (511i64 : go.GoUInt64));
            _x479 = @:tmpset0 __tmp__._0;
            _x478 = @:tmpset0 __tmp__._1;
        };
        var _x480:go.GoUInt64 = (0 : go.GoUInt64);
        var _x481:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x462, (-1i64 : go.GoUInt64));
            _x481 = @:tmpset0 __tmp__._0;
            _x480 = @:tmpset0 __tmp__._1;
        };
        var _x482:go.GoUInt64 = (0 : go.GoUInt64);
        var _x483:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x462, (-1i64 : go.GoUInt64));
            _x483 = @:tmpset0 __tmp__._0;
            _x482 = @:tmpset0 __tmp__._1;
        };
        var _x484:go.GoUInt64 = (0 : go.GoUInt64);
        var _x485:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x462, (-1i64 : go.GoUInt64));
            _x485 = @:tmpset0 __tmp__._0;
            _x484 = @:tmpset0 __tmp__._1;
        };
        var _x486:go.GoUInt64 = (0 : go.GoUInt64);
        var _x487:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x462, (-1i64 : go.GoUInt64));
            _x487 = @:tmpset0 __tmp__._0;
            _x486 = @:tmpset0 __tmp__._1;
        };
        var _x488:go.GoUInt64 = (0 : go.GoUInt64);
        var _x489:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x462, (-1i64 : go.GoUInt64));
            _x489 = @:tmpset0 __tmp__._0;
            _x488 = @:tmpset0 __tmp__._1;
        };
        var _x490:go.GoUInt64 = (0 : go.GoUInt64);
        var _x491:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x462, (-1i64 : go.GoUInt64));
            _x491 = @:tmpset0 __tmp__._0;
            _x490 = @:tmpset0 __tmp__._1;
        };
        var _x492:go.GoUInt64 = (0 : go.GoUInt64);
        var _x493:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x462, (-1i64 : go.GoUInt64));
            _x493 = @:tmpset0 __tmp__._0;
            _x492 = @:tmpset0 __tmp__._1;
        };
        var _x494:go.GoUInt64 = (0 : go.GoUInt64);
        var _x495:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x462, (-1i64 : go.GoUInt64));
            _x495 = @:tmpset0 __tmp__._0;
            _x494 = @:tmpset0 __tmp__._1;
        };
        var _x496:go.GoUInt64 = (0 : go.GoUInt64);
        var _x497:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x495, _x492, (0i64 : go.GoUInt64));
            _x496 = @:tmpset0 __tmp__._0;
            _x497 = @:tmpset0 __tmp__._1;
        };
        var _x498:go.GoUInt64 = (0 : go.GoUInt64);
        var _x499:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x493, _x490, ((_x497 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x498 = @:tmpset0 __tmp__._0;
            _x499 = @:tmpset0 __tmp__._1;
        };
        var _x500:go.GoUInt64 = (0 : go.GoUInt64);
        var _x501:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x491, _x488, ((_x499 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x500 = @:tmpset0 __tmp__._0;
            _x501 = @:tmpset0 __tmp__._1;
        };
        var _x502:go.GoUInt64 = (0 : go.GoUInt64);
        var _x503:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x489, _x486, ((_x501 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x502 = @:tmpset0 __tmp__._0;
            _x503 = @:tmpset0 __tmp__._1;
        };
        var _x504:go.GoUInt64 = (0 : go.GoUInt64);
        var _x505:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x487, _x484, ((_x503 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x504 = @:tmpset0 __tmp__._0;
            _x505 = @:tmpset0 __tmp__._1;
        };
        var _x506:go.GoUInt64 = (0 : go.GoUInt64);
        var _x507:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x485, _x482, ((_x505 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x506 = @:tmpset0 __tmp__._0;
            _x507 = @:tmpset0 __tmp__._1;
        };
        var _x508:go.GoUInt64 = (0 : go.GoUInt64);
        var _x509:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x483, _x480, ((_x507 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x508 = @:tmpset0 __tmp__._0;
            _x509 = @:tmpset0 __tmp__._1;
        };
        var _x510:go.GoUInt64 = (0 : go.GoUInt64);
        var _x511:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x481, _x478, ((_x509 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x510 = @:tmpset0 __tmp__._0;
            _x511 = @:tmpset0 __tmp__._1;
        };
        var _x513:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x462, _x494, (0i64 : go.GoUInt64));
            _x513 = @:tmpset0 __tmp__._1;
        };
        var _x514:go.GoUInt64 = (0 : go.GoUInt64);
        var _x515:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x464, _x496, ((_x513 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x514 = @:tmpset0 __tmp__._0;
            _x515 = @:tmpset0 __tmp__._1;
        };
        var _x516:go.GoUInt64 = (0 : go.GoUInt64);
        var _x517:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x466, _x498, ((_x515 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x516 = @:tmpset0 __tmp__._0;
            _x517 = @:tmpset0 __tmp__._1;
        };
        var _x518:go.GoUInt64 = (0 : go.GoUInt64);
        var _x519:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x468, _x500, ((_x517 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x518 = @:tmpset0 __tmp__._0;
            _x519 = @:tmpset0 __tmp__._1;
        };
        var _x520:go.GoUInt64 = (0 : go.GoUInt64);
        var _x521:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x470, _x502, ((_x519 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x520 = @:tmpset0 __tmp__._0;
            _x521 = @:tmpset0 __tmp__._1;
        };
        var _x522:go.GoUInt64 = (0 : go.GoUInt64);
        var _x523:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x472, _x504, ((_x521 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x522 = @:tmpset0 __tmp__._0;
            _x523 = @:tmpset0 __tmp__._1;
        };
        var _x524:go.GoUInt64 = (0 : go.GoUInt64);
        var _x525:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x474, _x506, ((_x523 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x524 = @:tmpset0 __tmp__._0;
            _x525 = @:tmpset0 __tmp__._1;
        };
        var _x526:go.GoUInt64 = (0 : go.GoUInt64);
        var _x527:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x476, _x508, ((_x525 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x526 = @:tmpset0 __tmp__._0;
            _x527 = @:tmpset0 __tmp__._1;
        };
        var _x528:go.GoUInt64 = (0 : go.GoUInt64);
        var _x529:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x477 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x461 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x443 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x411 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x510, ((_x527 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x528 = @:tmpset0 __tmp__._0;
            _x529 = @:tmpset0 __tmp__._1;
        };
        var _x530:go.GoUInt64 = (0 : go.GoUInt64);
        var _x531:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x514, _arg1[(8 : go.GoInt)], (0i64 : go.GoUInt64));
            _x530 = @:tmpset0 __tmp__._0;
            _x531 = @:tmpset0 __tmp__._1;
        };
        var _x532:go.GoUInt64 = (0 : go.GoUInt64);
        var _x533:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x516, (0i64 : go.GoUInt64), ((_x531 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x532 = @:tmpset0 __tmp__._0;
            _x533 = @:tmpset0 __tmp__._1;
        };
        var _x534:go.GoUInt64 = (0 : go.GoUInt64);
        var _x535:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x518, (0i64 : go.GoUInt64), ((_x533 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x534 = @:tmpset0 __tmp__._0;
            _x535 = @:tmpset0 __tmp__._1;
        };
        var _x536:go.GoUInt64 = (0 : go.GoUInt64);
        var _x537:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x520, (0i64 : go.GoUInt64), ((_x535 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x536 = @:tmpset0 __tmp__._0;
            _x537 = @:tmpset0 __tmp__._1;
        };
        var _x538:go.GoUInt64 = (0 : go.GoUInt64);
        var _x539:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x522, (0i64 : go.GoUInt64), ((_x537 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x538 = @:tmpset0 __tmp__._0;
            _x539 = @:tmpset0 __tmp__._1;
        };
        var _x540:go.GoUInt64 = (0 : go.GoUInt64);
        var _x541:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x524, (0i64 : go.GoUInt64), ((_x539 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x540 = @:tmpset0 __tmp__._0;
            _x541 = @:tmpset0 __tmp__._1;
        };
        var _x542:go.GoUInt64 = (0 : go.GoUInt64);
        var _x543:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x526, (0i64 : go.GoUInt64), ((_x541 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x542 = @:tmpset0 __tmp__._0;
            _x543 = @:tmpset0 __tmp__._1;
        };
        var _x544:go.GoUInt64 = (0 : go.GoUInt64);
        var _x545:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x528, (0i64 : go.GoUInt64), ((_x543 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x544 = @:tmpset0 __tmp__._0;
            _x545 = @:tmpset0 __tmp__._1;
        };
        var _x546:go.GoUInt64 = (0 : go.GoUInt64);
        var _x547:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x530, (511i64 : go.GoUInt64));
            _x547 = @:tmpset0 __tmp__._0;
            _x546 = @:tmpset0 __tmp__._1;
        };
        var _x548:go.GoUInt64 = (0 : go.GoUInt64);
        var _x549:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x530, (-1i64 : go.GoUInt64));
            _x549 = @:tmpset0 __tmp__._0;
            _x548 = @:tmpset0 __tmp__._1;
        };
        var _x550:go.GoUInt64 = (0 : go.GoUInt64);
        var _x551:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x530, (-1i64 : go.GoUInt64));
            _x551 = @:tmpset0 __tmp__._0;
            _x550 = @:tmpset0 __tmp__._1;
        };
        var _x552:go.GoUInt64 = (0 : go.GoUInt64);
        var _x553:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x530, (-1i64 : go.GoUInt64));
            _x553 = @:tmpset0 __tmp__._0;
            _x552 = @:tmpset0 __tmp__._1;
        };
        var _x554:go.GoUInt64 = (0 : go.GoUInt64);
        var _x555:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x530, (-1i64 : go.GoUInt64));
            _x555 = @:tmpset0 __tmp__._0;
            _x554 = @:tmpset0 __tmp__._1;
        };
        var _x556:go.GoUInt64 = (0 : go.GoUInt64);
        var _x557:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x530, (-1i64 : go.GoUInt64));
            _x557 = @:tmpset0 __tmp__._0;
            _x556 = @:tmpset0 __tmp__._1;
        };
        var _x558:go.GoUInt64 = (0 : go.GoUInt64);
        var _x559:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x530, (-1i64 : go.GoUInt64));
            _x559 = @:tmpset0 __tmp__._0;
            _x558 = @:tmpset0 __tmp__._1;
        };
        var _x560:go.GoUInt64 = (0 : go.GoUInt64);
        var _x561:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x530, (-1i64 : go.GoUInt64));
            _x561 = @:tmpset0 __tmp__._0;
            _x560 = @:tmpset0 __tmp__._1;
        };
        var _x562:go.GoUInt64 = (0 : go.GoUInt64);
        var _x563:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x530, (-1i64 : go.GoUInt64));
            _x563 = @:tmpset0 __tmp__._0;
            _x562 = @:tmpset0 __tmp__._1;
        };
        var _x564:go.GoUInt64 = (0 : go.GoUInt64);
        var _x565:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x563, _x560, (0i64 : go.GoUInt64));
            _x564 = @:tmpset0 __tmp__._0;
            _x565 = @:tmpset0 __tmp__._1;
        };
        var _x566:go.GoUInt64 = (0 : go.GoUInt64);
        var _x567:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x561, _x558, ((_x565 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x566 = @:tmpset0 __tmp__._0;
            _x567 = @:tmpset0 __tmp__._1;
        };
        var _x568:go.GoUInt64 = (0 : go.GoUInt64);
        var _x569:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x559, _x556, ((_x567 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x568 = @:tmpset0 __tmp__._0;
            _x569 = @:tmpset0 __tmp__._1;
        };
        var _x570:go.GoUInt64 = (0 : go.GoUInt64);
        var _x571:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x557, _x554, ((_x569 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x570 = @:tmpset0 __tmp__._0;
            _x571 = @:tmpset0 __tmp__._1;
        };
        var _x572:go.GoUInt64 = (0 : go.GoUInt64);
        var _x573:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x555, _x552, ((_x571 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x572 = @:tmpset0 __tmp__._0;
            _x573 = @:tmpset0 __tmp__._1;
        };
        var _x574:go.GoUInt64 = (0 : go.GoUInt64);
        var _x575:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x553, _x550, ((_x573 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x574 = @:tmpset0 __tmp__._0;
            _x575 = @:tmpset0 __tmp__._1;
        };
        var _x576:go.GoUInt64 = (0 : go.GoUInt64);
        var _x577:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x551, _x548, ((_x575 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x576 = @:tmpset0 __tmp__._0;
            _x577 = @:tmpset0 __tmp__._1;
        };
        var _x578:go.GoUInt64 = (0 : go.GoUInt64);
        var _x579:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x549, _x546, ((_x577 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x578 = @:tmpset0 __tmp__._0;
            _x579 = @:tmpset0 __tmp__._1;
        };
        var _x581:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x530, _x562, (0i64 : go.GoUInt64));
            _x581 = @:tmpset0 __tmp__._1;
        };
        var _x582:go.GoUInt64 = (0 : go.GoUInt64);
        var _x583:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x532, _x564, ((_x581 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x582 = @:tmpset0 __tmp__._0;
            _x583 = @:tmpset0 __tmp__._1;
        };
        var _x584:go.GoUInt64 = (0 : go.GoUInt64);
        var _x585:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x534, _x566, ((_x583 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x584 = @:tmpset0 __tmp__._0;
            _x585 = @:tmpset0 __tmp__._1;
        };
        var _x586:go.GoUInt64 = (0 : go.GoUInt64);
        var _x587:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x536, _x568, ((_x585 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x586 = @:tmpset0 __tmp__._0;
            _x587 = @:tmpset0 __tmp__._1;
        };
        var _x588:go.GoUInt64 = (0 : go.GoUInt64);
        var _x589:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x538, _x570, ((_x587 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x588 = @:tmpset0 __tmp__._0;
            _x589 = @:tmpset0 __tmp__._1;
        };
        var _x590:go.GoUInt64 = (0 : go.GoUInt64);
        var _x591:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x540, _x572, ((_x589 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x590 = @:tmpset0 __tmp__._0;
            _x591 = @:tmpset0 __tmp__._1;
        };
        var _x592:go.GoUInt64 = (0 : go.GoUInt64);
        var _x593:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x542, _x574, ((_x591 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x592 = @:tmpset0 __tmp__._0;
            _x593 = @:tmpset0 __tmp__._1;
        };
        var _x594:go.GoUInt64 = (0 : go.GoUInt64);
        var _x595:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x544, _x576, ((_x593 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x594 = @:tmpset0 __tmp__._0;
            _x595 = @:tmpset0 __tmp__._1;
        };
        var _x596:go.GoUInt64 = (0 : go.GoUInt64);
        var _x597:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x545 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x529 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x511 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x479 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x578, ((_x595 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x596 = @:tmpset0 __tmp__._0;
            _x597 = @:tmpset0 __tmp__._1;
        };
        var _x598 = ((((_x597 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + ((((_x579 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64) + _x547 : go.GoUInt64)) : go.GoUInt64) : go.GoUInt64);
        var _x599:go.GoUInt64 = (0 : go.GoUInt64);
        var _x600:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x582, (-1i64 : go.GoUInt64), (0i64 : go.GoUInt64));
            _x599 = @:tmpset0 __tmp__._0;
            _x600 = @:tmpset0 __tmp__._1;
        };
        var _x601:go.GoUInt64 = (0 : go.GoUInt64);
        var _x602:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x584, (-1i64 : go.GoUInt64), ((_x600 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x601 = @:tmpset0 __tmp__._0;
            _x602 = @:tmpset0 __tmp__._1;
        };
        var _x603:go.GoUInt64 = (0 : go.GoUInt64);
        var _x604:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x586, (-1i64 : go.GoUInt64), ((_x602 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x603 = @:tmpset0 __tmp__._0;
            _x604 = @:tmpset0 __tmp__._1;
        };
        var _x605:go.GoUInt64 = (0 : go.GoUInt64);
        var _x606:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x588, (-1i64 : go.GoUInt64), ((_x604 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x605 = @:tmpset0 __tmp__._0;
            _x606 = @:tmpset0 __tmp__._1;
        };
        var _x607:go.GoUInt64 = (0 : go.GoUInt64);
        var _x608:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x590, (-1i64 : go.GoUInt64), ((_x606 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x607 = @:tmpset0 __tmp__._0;
            _x608 = @:tmpset0 __tmp__._1;
        };
        var _x609:go.GoUInt64 = (0 : go.GoUInt64);
        var _x610:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x592, (-1i64 : go.GoUInt64), ((_x608 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x609 = @:tmpset0 __tmp__._0;
            _x610 = @:tmpset0 __tmp__._1;
        };
        var _x611:go.GoUInt64 = (0 : go.GoUInt64);
        var _x612:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x594, (-1i64 : go.GoUInt64), ((_x610 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x611 = @:tmpset0 __tmp__._0;
            _x612 = @:tmpset0 __tmp__._1;
        };
        var _x613:go.GoUInt64 = (0 : go.GoUInt64);
        var _x614:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x596, (-1i64 : go.GoUInt64), ((_x612 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x613 = @:tmpset0 __tmp__._0;
            _x614 = @:tmpset0 __tmp__._1;
        };
        var _x615:go.GoUInt64 = (0 : go.GoUInt64);
        var _x616:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x598, (511i64 : go.GoUInt64), ((_x614 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x615 = @:tmpset0 __tmp__._0;
            _x616 = @:tmpset0 __tmp__._1;
        };
        var _x618:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64((0i64 : go.GoUInt64), (0i64 : go.GoUInt64), ((_x616 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1) : go.GoUInt64));
            _x618 = @:tmpset0 __tmp__._1;
        };
        var _x619:go.GoUInt64 = (0 : go.GoUInt64), _x619__pointer__ = go.Go.pointer(_x619);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L4245"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x619__pointer__, (_x618 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x599, _x582);
        var _x620:go.GoUInt64 = (0 : go.GoUInt64), _x620__pointer__ = go.Go.pointer(_x620);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L4247"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x620__pointer__, (_x618 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x601, _x584);
        var _x621:go.GoUInt64 = (0 : go.GoUInt64), _x621__pointer__ = go.Go.pointer(_x621);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L4249"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x621__pointer__, (_x618 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x603, _x586);
        var _x622:go.GoUInt64 = (0 : go.GoUInt64), _x622__pointer__ = go.Go.pointer(_x622);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L4251"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x622__pointer__, (_x618 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x605, _x588);
        var _x623:go.GoUInt64 = (0 : go.GoUInt64), _x623__pointer__ = go.Go.pointer(_x623);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L4253"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x623__pointer__, (_x618 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x607, _x590);
        var _x624:go.GoUInt64 = (0 : go.GoUInt64), _x624__pointer__ = go.Go.pointer(_x624);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L4255"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x624__pointer__, (_x618 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x609, _x592);
        var _x625:go.GoUInt64 = (0 : go.GoUInt64), _x625__pointer__ = go.Go.pointer(_x625);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L4257"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x625__pointer__, (_x618 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x611, _x594);
        var _x626:go.GoUInt64 = (0 : go.GoUInt64), _x626__pointer__ = go.Go.pointer(_x626);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L4259"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x626__pointer__, (_x618 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x613, _x596);
        var _x627:go.GoUInt64 = (0 : go.GoUInt64), _x627__pointer__ = go.Go.pointer(_x627);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_fiat64.go#L4261"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521cmovznzu64._p521CmovznzU64(_x627__pointer__, (_x618 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), _x615, _x598);
        _out1[(0 : go.GoInt)] = _x619;
        _out1[(1 : go.GoInt)] = _x620;
        _out1[(2 : go.GoInt)] = _x621;
        _out1[(3 : go.GoInt)] = _x622;
        _out1[(4 : go.GoInt)] = _x623;
        _out1[(5 : go.GoInt)] = _x624;
        _out1[(6 : go.GoInt)] = _x625;
        _out1[(7 : go.GoInt)] = _x626;
        _out1[(8 : go.GoInt)] = _x627;
    }
