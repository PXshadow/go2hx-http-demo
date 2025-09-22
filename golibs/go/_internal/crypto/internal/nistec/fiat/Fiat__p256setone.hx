package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
function _p256SetOne(_out1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>):Void {
        _out1[(0 : go.GoInt)] = (1i64 : go.GoUInt64);
        _out1[(1 : go.GoInt)] = (-4294967296i64 : go.GoUInt64);
        _out1[(2 : go.GoInt)] = (-1i64 : go.GoUInt64);
        _out1[(3 : go.GoInt)] = (4294967294i64 : go.GoUInt64);
    }
