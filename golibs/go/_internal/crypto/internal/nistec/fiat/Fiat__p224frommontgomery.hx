package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p224FromMontgomery(_out1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224nonmontgomerydomainfieldelement.T_p224NonMontgomeryDomainFieldElement>, _arg1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>):Void {
        var _x1 = (_arg1[(0 : go.GoInt)] : go.GoUInt64);
        var _x2:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x1, (-1i64 : go.GoUInt64));
            _x2 = @:tmpset0 __tmp__._1;
        };
        var _x4:go.GoUInt64 = (0 : go.GoUInt64);
        var _x5:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, (4294967295i64 : go.GoUInt64));
            _x5 = @:tmpset0 __tmp__._0;
            _x4 = @:tmpset0 __tmp__._1;
        };
        var _x6:go.GoUInt64 = (0 : go.GoUInt64);
        var _x7:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, (-1i64 : go.GoUInt64));
            _x7 = @:tmpset0 __tmp__._0;
            _x6 = @:tmpset0 __tmp__._1;
        };
        var _x8:go.GoUInt64 = (0 : go.GoUInt64);
        var _x9:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x2, (-4294967296i64 : go.GoUInt64));
            _x9 = @:tmpset0 __tmp__._0;
            _x8 = @:tmpset0 __tmp__._1;
        };
        var _x10:go.GoUInt64 = (0 : go.GoUInt64);
        var _x11:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x9, _x6, (0i64 : go.GoUInt64));
            _x10 = @:tmpset0 __tmp__._0;
            _x11 = @:tmpset0 __tmp__._1;
        };
        var _x12:go.GoUInt64 = (0 : go.GoUInt64);
        var _x13:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x7, _x4, ((_x11 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x12 = @:tmpset0 __tmp__._0;
            _x13 = @:tmpset0 __tmp__._1;
        };
        var _x15:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x1, _x2, (0i64 : go.GoUInt64));
            _x15 = @:tmpset0 __tmp__._1;
        };
        var _x16:go.GoUInt64 = (0 : go.GoUInt64);
        var _x17:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x8, ((_x15 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x16 = @:tmpset0 __tmp__._0;
            _x17 = @:tmpset0 __tmp__._1;
        };
        var _x18:go.GoUInt64 = (0 : go.GoUInt64);
        var _x19:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x10, ((_x17 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x18 = @:tmpset0 __tmp__._0;
            _x19 = @:tmpset0 __tmp__._1;
        };
        var _x20:go.GoUInt64 = (0 : go.GoUInt64);
        var _x21:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64((0i64 : go.GoUInt64), _x12, ((_x19 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x20 = @:tmpset0 __tmp__._0;
            _x21 = @:tmpset0 __tmp__._1;
        };
        var _x22:go.GoUInt64 = (0 : go.GoUInt64);
        var _x23:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x16, _arg1[(1 : go.GoInt)], (0i64 : go.GoUInt64));
            _x22 = @:tmpset0 __tmp__._0;
            _x23 = @:tmpset0 __tmp__._1;
        };
        var _x24:go.GoUInt64 = (0 : go.GoUInt64);
        var _x25:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x18, (0i64 : go.GoUInt64), ((_x23 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x24 = @:tmpset0 __tmp__._0;
            _x25 = @:tmpset0 __tmp__._1;
        };
        var _x26:go.GoUInt64 = (0 : go.GoUInt64);
        var _x27:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x20, (0i64 : go.GoUInt64), ((_x25 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x26 = @:tmpset0 __tmp__._0;
            _x27 = @:tmpset0 __tmp__._1;
        };
        var _x28:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x22, (-1i64 : go.GoUInt64));
            _x28 = @:tmpset0 __tmp__._1;
        };
        var _x30:go.GoUInt64 = (0 : go.GoUInt64);
        var _x31:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x28, (4294967295i64 : go.GoUInt64));
            _x31 = @:tmpset0 __tmp__._0;
            _x30 = @:tmpset0 __tmp__._1;
        };
        var _x32:go.GoUInt64 = (0 : go.GoUInt64);
        var _x33:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x28, (-1i64 : go.GoUInt64));
            _x33 = @:tmpset0 __tmp__._0;
            _x32 = @:tmpset0 __tmp__._1;
        };
        var _x34:go.GoUInt64 = (0 : go.GoUInt64);
        var _x35:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x28, (-4294967296i64 : go.GoUInt64));
            _x35 = @:tmpset0 __tmp__._0;
            _x34 = @:tmpset0 __tmp__._1;
        };
        var _x36:go.GoUInt64 = (0 : go.GoUInt64);
        var _x37:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x35, _x32, (0i64 : go.GoUInt64));
            _x36 = @:tmpset0 __tmp__._0;
            _x37 = @:tmpset0 __tmp__._1;
        };
        var _x38:go.GoUInt64 = (0 : go.GoUInt64);
        var _x39:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x33, _x30, ((_x37 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x38 = @:tmpset0 __tmp__._0;
            _x39 = @:tmpset0 __tmp__._1;
        };
        var _x41:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x22, _x28, (0i64 : go.GoUInt64));
            _x41 = @:tmpset0 __tmp__._1;
        };
        var _x42:go.GoUInt64 = (0 : go.GoUInt64);
        var _x43:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x24, _x34, ((_x41 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x42 = @:tmpset0 __tmp__._0;
            _x43 = @:tmpset0 __tmp__._1;
        };
        var _x44:go.GoUInt64 = (0 : go.GoUInt64);
        var _x45:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x26, _x36, ((_x43 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x44 = @:tmpset0 __tmp__._0;
            _x45 = @:tmpset0 __tmp__._1;
        };
        var _x46:go.GoUInt64 = (0 : go.GoUInt64);
        var _x47:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x27 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + ((((_x21 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + ((((_x13 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x5 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x38, ((_x45 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x46 = @:tmpset0 __tmp__._0;
            _x47 = @:tmpset0 __tmp__._1;
        };
        var _x48:go.GoUInt64 = (0 : go.GoUInt64);
        var _x49:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x42, _arg1[(2 : go.GoInt)], (0i64 : go.GoUInt64));
            _x48 = @:tmpset0 __tmp__._0;
            _x49 = @:tmpset0 __tmp__._1;
        };
        var _x50:go.GoUInt64 = (0 : go.GoUInt64);
        var _x51:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x44, (0i64 : go.GoUInt64), ((_x49 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x50 = @:tmpset0 __tmp__._0;
            _x51 = @:tmpset0 __tmp__._1;
        };
        var _x52:go.GoUInt64 = (0 : go.GoUInt64);
        var _x53:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x46, (0i64 : go.GoUInt64), ((_x51 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x52 = @:tmpset0 __tmp__._0;
            _x53 = @:tmpset0 __tmp__._1;
        };
        var _x54:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x48, (-1i64 : go.GoUInt64));
            _x54 = @:tmpset0 __tmp__._1;
        };
        var _x56:go.GoUInt64 = (0 : go.GoUInt64);
        var _x57:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (4294967295i64 : go.GoUInt64));
            _x57 = @:tmpset0 __tmp__._0;
            _x56 = @:tmpset0 __tmp__._1;
        };
        var _x58:go.GoUInt64 = (0 : go.GoUInt64);
        var _x59:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-1i64 : go.GoUInt64));
            _x59 = @:tmpset0 __tmp__._0;
            _x58 = @:tmpset0 __tmp__._1;
        };
        var _x60:go.GoUInt64 = (0 : go.GoUInt64);
        var _x61:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x54, (-4294967296i64 : go.GoUInt64));
            _x61 = @:tmpset0 __tmp__._0;
            _x60 = @:tmpset0 __tmp__._1;
        };
        var _x62:go.GoUInt64 = (0 : go.GoUInt64);
        var _x63:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x61, _x58, (0i64 : go.GoUInt64));
            _x62 = @:tmpset0 __tmp__._0;
            _x63 = @:tmpset0 __tmp__._1;
        };
        var _x64:go.GoUInt64 = (0 : go.GoUInt64);
        var _x65:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x59, _x56, ((_x63 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x64 = @:tmpset0 __tmp__._0;
            _x65 = @:tmpset0 __tmp__._1;
        };
        var _x67:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x48, _x54, (0i64 : go.GoUInt64));
            _x67 = @:tmpset0 __tmp__._1;
        };
        var _x68:go.GoUInt64 = (0 : go.GoUInt64);
        var _x69:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x50, _x60, ((_x67 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x68 = @:tmpset0 __tmp__._0;
            _x69 = @:tmpset0 __tmp__._1;
        };
        var _x70:go.GoUInt64 = (0 : go.GoUInt64);
        var _x71:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x52, _x62, ((_x69 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x70 = @:tmpset0 __tmp__._0;
            _x71 = @:tmpset0 __tmp__._1;
        };
        var _x72:go.GoUInt64 = (0 : go.GoUInt64);
        var _x73:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x53 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + ((((_x47 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + ((((_x39 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x31 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x64, ((_x71 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x72 = @:tmpset0 __tmp__._0;
            _x73 = @:tmpset0 __tmp__._1;
        };
        var _x74:go.GoUInt64 = (0 : go.GoUInt64);
        var _x75:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x68, _arg1[(3 : go.GoInt)], (0i64 : go.GoUInt64));
            _x74 = @:tmpset0 __tmp__._0;
            _x75 = @:tmpset0 __tmp__._1;
        };
        var _x76:go.GoUInt64 = (0 : go.GoUInt64);
        var _x77:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x70, (0i64 : go.GoUInt64), ((_x75 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x76 = @:tmpset0 __tmp__._0;
            _x77 = @:tmpset0 __tmp__._1;
        };
        var _x78:go.GoUInt64 = (0 : go.GoUInt64);
        var _x79:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x72, (0i64 : go.GoUInt64), ((_x77 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x78 = @:tmpset0 __tmp__._0;
            _x79 = @:tmpset0 __tmp__._1;
        };
        var _x80:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x74, (-1i64 : go.GoUInt64));
            _x80 = @:tmpset0 __tmp__._1;
        };
        var _x82:go.GoUInt64 = (0 : go.GoUInt64);
        var _x83:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x80, (4294967295i64 : go.GoUInt64));
            _x83 = @:tmpset0 __tmp__._0;
            _x82 = @:tmpset0 __tmp__._1;
        };
        var _x84:go.GoUInt64 = (0 : go.GoUInt64);
        var _x85:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x80, (-1i64 : go.GoUInt64));
            _x85 = @:tmpset0 __tmp__._0;
            _x84 = @:tmpset0 __tmp__._1;
        };
        var _x86:go.GoUInt64 = (0 : go.GoUInt64);
        var _x87:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_x80, (-4294967296i64 : go.GoUInt64));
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
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x85, _x82, ((_x89 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x90 = @:tmpset0 __tmp__._0;
            _x91 = @:tmpset0 __tmp__._1;
        };
        var _x93:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x74, _x80, (0i64 : go.GoUInt64));
            _x93 = @:tmpset0 __tmp__._1;
        };
        var _x94:go.GoUInt64 = (0 : go.GoUInt64);
        var _x95:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x76, _x86, ((_x93 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x94 = @:tmpset0 __tmp__._0;
            _x95 = @:tmpset0 __tmp__._1;
        };
        var _x96:go.GoUInt64 = (0 : go.GoUInt64);
        var _x97:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(_x78, _x88, ((_x95 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x96 = @:tmpset0 __tmp__._0;
            _x97 = @:tmpset0 __tmp__._1;
        };
        var _x98:go.GoUInt64 = (0 : go.GoUInt64);
        var _x99:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_add64.add64(((((_x79 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + ((((_x73 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + ((((_x65 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x57 : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64)), _x90, ((_x97 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x98 = @:tmpset0 __tmp__._0;
            _x99 = @:tmpset0 __tmp__._1;
        };
        var _x100 = ((((_x99 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + ((((_x91 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64) + _x83 : go.GoUInt64)) : go.GoUInt64) : go.GoUInt64);
        var _x101:go.GoUInt64 = (0 : go.GoUInt64);
        var _x102:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x94, (1i64 : go.GoUInt64), (0i64 : go.GoUInt64));
            _x101 = @:tmpset0 __tmp__._0;
            _x102 = @:tmpset0 __tmp__._1;
        };
        var _x103:go.GoUInt64 = (0 : go.GoUInt64);
        var _x104:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x96, (-4294967296i64 : go.GoUInt64), ((_x102 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x103 = @:tmpset0 __tmp__._0;
            _x104 = @:tmpset0 __tmp__._1;
        };
        var _x105:go.GoUInt64 = (0 : go.GoUInt64);
        var _x106:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x98, (-1i64 : go.GoUInt64), ((_x104 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x105 = @:tmpset0 __tmp__._0;
            _x106 = @:tmpset0 __tmp__._1;
        };
        var _x107:go.GoUInt64 = (0 : go.GoUInt64);
        var _x108:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_x100, (4294967295i64 : go.GoUInt64), ((_x106 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x107 = @:tmpset0 __tmp__._0;
            _x108 = @:tmpset0 __tmp__._1;
        };
        var _x110:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.math.bits.Bits_sub64.sub64((0i64 : go.GoUInt64), (0i64 : go.GoUInt64), ((_x108 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1) : go.GoUInt64));
            _x110 = @:tmpset0 __tmp__._1;
        };
        var _x111:go.GoUInt64 = (0 : go.GoUInt64), _x111__pointer__ = go.Go.pointer(_x111);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_fiat64.go#L967"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224cmovznzu64._p224CmovznzU64(_x111__pointer__, (_x110 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1), _x101, _x94);
        var _x112:go.GoUInt64 = (0 : go.GoUInt64), _x112__pointer__ = go.Go.pointer(_x112);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_fiat64.go#L969"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224cmovznzu64._p224CmovznzU64(_x112__pointer__, (_x110 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1), _x103, _x96);
        var _x113:go.GoUInt64 = (0 : go.GoUInt64), _x113__pointer__ = go.Go.pointer(_x113);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_fiat64.go#L971"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224cmovznzu64._p224CmovznzU64(_x113__pointer__, (_x110 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1), _x105, _x98);
        var _x114:go.GoUInt64 = (0 : go.GoUInt64), _x114__pointer__ = go.Go.pointer(_x114);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_fiat64.go#L973"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224cmovznzu64._p224CmovznzU64(_x114__pointer__, (_x110 : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1), _x107, _x100);
        _out1[(0 : go.GoInt)] = _x111;
        _out1[(1 : go.GoInt)] = _x112;
        _out1[(2 : go.GoInt)] = _x113;
        _out1[(3 : go.GoInt)] = _x114;
    }
