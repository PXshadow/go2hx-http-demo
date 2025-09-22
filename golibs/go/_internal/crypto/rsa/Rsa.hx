package go._internal.crypto.rsa;
import go._internal.errors.Errors;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.crypto.internal.boring.bbig.Bbig;
import go._internal.crypto.internal.bigmod.Bigmod;
import go._internal.math.Math;
import go._internal.crypto.rand.Rand;
@:keep var __init_go2hx__ = {
        try {
            var __tmp__0 = go._internal.crypto.rsa.Rsa__hashprefixes._hashPrefixes, __tmp__1 = go._internal.crypto.rsa.Rsa__invalidsaltlenerr._invalidSaltLenErr, __tmp__2 = go._internal.crypto.rsa.Rsa__bigone._bigOne, __tmp__3 = go._internal.crypto.rsa.Rsa__errpublicmodulus._errPublicModulus, __tmp__4 = go._internal.crypto.rsa.Rsa__errpublicexponentsmall._errPublicExponentSmall, __tmp__5 = go._internal.crypto.rsa.Rsa__errpublicexponentlarge._errPublicExponentLarge, __tmp__6 = go._internal.crypto.rsa.Rsa_errmessagetoolong.errMessageTooLong, __tmp__7 = go._internal.crypto.rsa.Rsa_errdecryption.errDecryption, __tmp__8 = go._internal.crypto.rsa.Rsa_errverification.errVerification;
        } catch(__exception__) if (__exception__.message != "__return__") throw __exception__;
        true;
    };
