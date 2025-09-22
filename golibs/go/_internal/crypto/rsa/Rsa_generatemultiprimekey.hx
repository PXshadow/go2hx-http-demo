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
function generateMultiPrimeKey(_random:go._internal.io.Io_reader.Reader, _nprimes:go.GoInt, _bits:go.GoInt):{ var _0 : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>; var _1 : go.Error; } {
        var dp_218:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _n_243:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _todo_235:go.GoInt = (0 : go.GoInt);
        var _mn_222:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>);
        var _bP_194:go._internal.crypto.internal.boring.Boring_bigint.BigInt = (new go._internal.crypto.internal.boring.Boring_bigint.BigInt(0, 0) : go._internal.crypto.internal.boring.Boring_bigint.BigInt);
        var _priv_231:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey> = (null : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>);
        var p_211:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var n_208:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _bQ_195:go._internal.crypto.internal.boring.Boring_bigint.BigInt = (new go._internal.crypto.internal.boring.Boring_bigint.BigInt(0, 0) : go._internal.crypto.internal.boring.Boring_bigint.BigInt);
        var _mp_223:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>);
        var _pminus1_245:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _totient_244:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _primes_234:go.Slice<go.Ref<go._internal.math.big.Big_int_.Int_>> = (null : go.Slice<go.Ref<go._internal.math.big.Big_int_.Int_>>);
        var _pi_233:go.GoFloat64 = (0 : go.GoFloat64);
        var _bD_193:go._internal.crypto.internal.boring.Boring_bigint.BigInt = (new go._internal.crypto.internal.boring.Boring_bigint.BigInt(0, 0) : go._internal.crypto.internal.boring.Boring_bigint.BigInt);
        var dq_219:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _bN_167:go._internal.crypto.internal.boring.Boring_bigint.BigInt = (new go._internal.crypto.internal.boring.Boring_bigint.BigInt(0, 0) : go._internal.crypto.internal.boring.Boring_bigint.BigInt);
        var _ok_254:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _prime_250:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _i_236:go.GoInt = (0 : go.GoInt);
        var _err_199:go.Error = (null : go.Error);
        var _bDq_197:go._internal.crypto.internal.boring.Boring_bigint.BigInt = (new go._internal.crypto.internal.boring.Boring_bigint.BigInt(0, 0) : go._internal.crypto.internal.boring.Boring_bigint.BigInt);
        var e_209:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _j_242:go.GoInt = (0 : go.GoInt);
        var qinv_220:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var q_212:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var d_210:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _iterator_6373147_246:go.GoInt = (0 : go.GoInt);
        var _e_251:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _bE_174:go._internal.crypto.internal.boring.Boring_bigint.BigInt = (new go._internal.crypto.internal.boring.Boring_bigint.BigInt(0, 0) : go._internal.crypto.internal.boring.Boring_bigint.BigInt);
        var _err_237:go.Error = (null : go.Error);
        var nextSetOfPrimesBreak = false;
        var _primeLimit_232:go.GoFloat64 = (0 : go.GoFloat64);
        var _key_228:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey> = (null : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>);
        var _e64_221:go.GoInt64 = (0 : go.GoInt64);
        var _bQinv_198:go._internal.crypto.internal.boring.Boring_bigint.BigInt = (new go._internal.crypto.internal.boring.Boring_bigint.BigInt(0, 0) : go._internal.crypto.internal.boring.Boring_bigint.BigInt);
        var _bDp_196:go._internal.crypto.internal.boring.Boring_bigint.BigInt = (new go._internal.crypto.internal.boring.Boring_bigint.BigInt(0, 0) : go._internal.crypto.internal.boring.Boring_bigint.BigInt);
        var _mq_224:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>);
        var _prime_241:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _i_238:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L295"
                    go._internal.crypto.internal.randutil.Randutil_maybereadbyte.maybeReadByte(_random);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L297"
                    if ((((false && ({
                        final __t__ = _random;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (new go.AnyInterface(go.Go.asInterface((0 : go._internal.crypto.internal.boring.Boring_t_randreader.T_randReader), _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotboringdotboring_t_randreaderdott_randreader.__type__godot_internaldotcryptodotinternaldotboringdotBoring_t_randreaderdotT_randReader), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotboringdotboring_t_randreaderdott_randreader.__type__godot_internaldotcryptodotinternaldotboringdotBoring_t_randreaderdotT_randReader))) : Bool) && _nprimes == ((2 : go.GoInt)) : Bool) && (((_bits == ((2048 : go.GoInt)) || _bits == ((3072 : go.GoInt)) : Bool) || (_bits == (4096 : go.GoInt)) : Bool)) : Bool)) {
                        _gotoNext = 6370300i64;
                    } else {
                        _gotoNext = 6371353i64;
                    };
                } else if (__value__ == (6370300i64)) {
                    {
                        var __tmp__ = go._internal.crypto.internal.boring.Boring_generatekeyrsa.generateKeyRSA(_bits);
                        _bN_167 = @:tmpset0 __tmp__._0;
                        _bE_174 = @:tmpset0 __tmp__._1;
                        _bD_193 = @:tmpset0 __tmp__._2;
                        _bP_194 = @:tmpset0 __tmp__._3;
                        _bQ_195 = @:tmpset0 __tmp__._4;
                        _bDp_196 = @:tmpset0 __tmp__._5;
                        _bDq_197 = @:tmpset0 __tmp__._6;
                        _bQinv_198 = @:tmpset0 __tmp__._7;
                        _err_199 = @:tmpset0 __tmp__._8;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L300"
                    if (_err_199 != null) {
                        _gotoNext = 6370392i64;
                    } else {
                        _gotoNext = 6370419i64;
                    };
                } else if (__value__ == (6370392i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L301"
                    return { _0 : null, _1 : _err_199 };
                    _gotoNext = 6370419i64;
                } else if (__value__ == (6370419i64)) {
                    n_208 = go._internal.crypto.internal.boring.bbig.Bbig_dec.dec(_bN_167);
                    e_209 = go._internal.crypto.internal.boring.bbig.Bbig_dec.dec(_bE_174);
                    d_210 = go._internal.crypto.internal.boring.bbig.Bbig_dec.dec(_bD_193);
                    p_211 = go._internal.crypto.internal.boring.bbig.Bbig_dec.dec(_bP_194);
                    q_212 = go._internal.crypto.internal.boring.bbig.Bbig_dec.dec(_bQ_195);
                    dp_218 = go._internal.crypto.internal.boring.bbig.Bbig_dec.dec(_bDp_196);
                    dq_219 = go._internal.crypto.internal.boring.bbig.Bbig_dec.dec(_bDq_197);
                    qinv_220 = go._internal.crypto.internal.boring.bbig.Bbig_dec.dec(_bQinv_198);
                    _e64_221 = e_209.int64();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L312"
                    if ((!e_209.isInt64() || (((_e64_221 : go.GoInt) : go.GoInt64) != _e64_221) : Bool)) {
                        _gotoNext = 6370650i64;
                    } else {
                        _gotoNext = 6370733i64;
                    };
                } else if (__value__ == (6370650i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L313"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("crypto/rsa: generated key exponent too large" : go.GoString)) };
                    _gotoNext = 6370733i64;
                } else if (__value__ == (6370733i64)) {
                    {
                        var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newmodulusfrombig.newModulusFromBig(n_208);
                        _mn_222 = @:tmpset0 __tmp__._0;
                        _err_199 = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L317"
                    if (_err_199 != null) {
                        _gotoNext = 6370788i64;
                    } else {
                        _gotoNext = 6370815i64;
                    };
                } else if (__value__ == (6370788i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L318"
                    return { _0 : null, _1 : _err_199 };
                    _gotoNext = 6370815i64;
                } else if (__value__ == (6370815i64)) {
                    {
                        var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newmodulusfrombig.newModulusFromBig(p_211);
                        _mp_223 = @:tmpset0 __tmp__._0;
                        _err_199 = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L321"
                    if (_err_199 != null) {
                        _gotoNext = 6370870i64;
                    } else {
                        _gotoNext = 6370897i64;
                    };
                } else if (__value__ == (6370870i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L322"
                    return { _0 : null, _1 : _err_199 };
                    _gotoNext = 6370897i64;
                } else if (__value__ == (6370897i64)) {
                    {
                        var __tmp__ = go._internal.crypto.internal.bigmod.Bigmod_newmodulusfrombig.newModulusFromBig(q_212);
                        _mq_224 = @:tmpset0 __tmp__._0;
                        _err_199 = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L325"
                    if (_err_199 != null) {
                        _gotoNext = 6370952i64;
                    } else {
                        _gotoNext = 6370980i64;
                    };
                } else if (__value__ == (6370952i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L326"
                    return { _0 : null, _1 : _err_199 };
                    _gotoNext = 6370980i64;
                } else if (__value__ == (6370980i64)) {
                    _key_228 = (go.Go.setRef(({ publicKey : ({  } : go._internal.crypto.rsa.Rsa_publickey.PublicKey), primes : (new go.Slice<go.Ref<go._internal.math.big.Big_int_.Int_>>(2, 2, ...[p_211, q_212]) : go.Slice<go.Ref<go._internal.math.big.Big_int_.Int_>>), precomputed : ({ cRTValues : (new go.Slice<go._internal.crypto.rsa.Rsa_crtvalue.CRTValue>((0 : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((0 : go.GoInt).toBasic() > 0 ? (0 : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.crypto.rsa.Rsa_crtvalue.CRTValue)]) : go.Slice<go._internal.crypto.rsa.Rsa_crtvalue.CRTValue>), _n : _mn_222, _p : _mp_223, _q : _mq_224 } : go._internal.crypto.rsa.Rsa_precomputedvalues.PrecomputedValues) } : go._internal.crypto.rsa.Rsa_privatekey.PrivateKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey })) : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L346"
                    return { _0 : _key_228, _1 : (null : go.Error) };
                    _gotoNext = 6371353i64;
                } else if (__value__ == (6371353i64)) {
                    _priv_231 = (go.Go.setRef(({} : go._internal.crypto.rsa.Rsa_privatekey.PrivateKey), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_privatekeydotprivatekey.__type__godot_internaldotcryptodotrsadotRsa_privatekeydotPrivateKey })) : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>);
                    (@:checkr _priv_231 ?? throw "null pointer dereference").publicKey.e = (65537 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L352"
                    if ((_nprimes < (2 : go.GoInt) : Bool)) {
                        _gotoNext = 6371410i64;
                    } else {
                        _gotoNext = 6371501i64;
                    };
                } else if (__value__ == (6371410i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L353"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("crypto/rsa: GenerateMultiPrimeKey: nprimes must be >= 2" : go.GoString)) };
                    _gotoNext = 6371501i64;
                } else if (__value__ == (6371501i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L356"
                    if ((_bits < (64 : go.GoInt) : Bool)) {
                        _gotoNext = 6371514i64;
                    } else {
                        _gotoNext = 6372032i64;
                    };
                } else if (__value__ == (6371514i64)) {
                    _primeLimit_232 = (((1i64 : go.GoUInt64) << ((_bits / _nprimes : go.GoInt) : go.GoUInt) : go.GoUInt64) : go.GoFloat64);
                    _pi_233 = (_primeLimit_232 / ((go._internal.math.Math_log.log(_primeLimit_232) - (1 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                    _pi_233 = (_pi_233 / ((4 : go.GoFloat64)) : go.GoFloat64);
                    _pi_233 = (_pi_233 / ((2 : go.GoFloat64)) : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L366"
                    if ((_pi_233 <= (_nprimes : go.GoFloat64) : Bool)) {
                        _gotoNext = 6371926i64;
                    } else {
                        _gotoNext = 6372032i64;
                    };
                } else if (__value__ == (6371926i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L367"
                    return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("crypto/rsa: too few primes of given length to generate an RSA key" : go.GoString)) };
                    _gotoNext = 6372032i64;
                } else if (__value__ == (6372032i64)) {
                    _primes_234 = (new go.Slice<go.Ref<go._internal.math.big.Big_int_.Int_>>((_nprimes : go.GoInt).toBasic(), 0) : go.Slice<go.Ref<go._internal.math.big.Big_int_.Int_>>);
                    _gotoNext = 6372069i64;
                } else if (__value__ == (6372069i64)) {
                    0i64;
                    nextSetOfPrimesBreak = false;
                    _gotoNext = 6372087i64;
                } else if (__value__ == (6372087i64)) {
                    //"file:///#L0"
                    if (!nextSetOfPrimesBreak) {
                        _gotoNext = 6372091i64;
                    } else {
                        _gotoNext = 6373649i64;
                    };
                } else if (__value__ == (6372091i64)) {
                    _todo_235 = _bits;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L387"
                    if ((_nprimes >= (7 : go.GoInt) : Bool)) {
                        _gotoNext = 6372622i64;
                    } else {
                        _gotoNext = 6372659i64;
                    };
                } else if (__value__ == (6372622i64)) {
                    _todo_235 = (_todo_235 + ((((_nprimes - (2 : go.GoInt) : go.GoInt)) / (5 : go.GoInt) : go.GoInt)) : go.GoInt);
                    _gotoNext = 6372659i64;
                } else if (__value__ == (6372658i64)) {
                    _i_236 = (0 : go.GoInt);
                    _gotoNext = 6372659i64;
                } else if (__value__ == (6372659i64)) {
                    _gotoNext = 6372658i64;
                    //"file:///#L0"
                    if ((_i_236 < _nprimes : Bool)) {
                        _gotoNext = 6372688i64;
                    } else {
                        _gotoNext = 6372893i64;
                    };
                } else if (__value__ == (6372688i64)) {
                    {
                        var __tmp__ = go._internal.crypto.rand.Rand_prime.prime(_random, (_todo_235 / ((_nprimes - _i_236 : go.GoInt)) : go.GoInt));
                        _primes_234[(_i_236 : go.GoInt)] = @:tmpset0 __tmp__._0;
                        _err_237 = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L393"
                    if (_err_237 != null) {
                        _gotoNext = 6372781i64;
                    } else {
                        _gotoNext = 6372811i64;
                    };
                } else if (__value__ == (6372781i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L394"
                    return { _0 : null, _1 : _err_237 };
                    _gotoNext = 6372811i64;
                } else if (__value__ == (6372811i64)) {
                    _todo_235 = (_todo_235 - (_primes_234[(_i_236 : go.GoInt)].bitLen()) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L390"
                    _i_236++;
                    _gotoNext = 6372659i64;
                } else if (__value__ == (6372893i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L400"
                    if ((0i64 : go.GoInt) < (_primes_234.length)) {
                        _gotoNext = 6373029i64;
                    } else {
                        _gotoNext = 6373035i64;
                    };
                } else if (__value__ == (6372897i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L400"
                    _i_238++;
                    _gotoNext = 6373030i64;
                } else if (__value__ == (6372922i64)) {
                    _prime_241 = _primes_234[(_i_238 : go.GoInt)];
                    _gotoNext = 6372926i64;
                } else if (__value__ == (6372926i64)) {
                    _j_242 = (0 : go.GoInt);
                    _gotoNext = 6372927i64;
                } else if (__value__ == (6372927i64)) {
                    //"file:///#L0"
                    if ((_j_242 < _i_238 : Bool)) {
                        _gotoNext = 6372950i64;
                    } else {
                        _gotoNext = 6372897i64;
                    };
                } else if (__value__ == (6372946i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L401"
                    _j_242++;
                    _gotoNext = 6372927i64;
                } else if (__value__ == (6372950i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L402"
                    if (_prime_241.cmp(_primes_234[(_j_242 : go.GoInt)]) == ((0 : go.GoInt))) {
                        _gotoNext = 6372985i64;
                    } else {
                        _gotoNext = 6372946i64;
                    };
                } else if (__value__ == (6372985i64)) {
                    _gotoNext = 6372087i64;
                } else if (__value__ == (6373029i64)) {
                    _gotoNext = 6373029i64;
                    {
                        final __tmp__0 = 0i64;
                        final __tmp__1 = _primes_234[(0i64 : go.GoInt)];
                        _i_238 = @:binopAssign __tmp__0;
                        _prime_241 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 6373030i64;
                } else if (__value__ == (6373030i64)) {
                    //"file:///#L0"
                    if (_i_238 < (_primes_234.length)) {
                        _gotoNext = 6372922i64;
                    } else {
                        _gotoNext = 6373035i64;
                    };
                } else if (__value__ == (6373035i64)) {
                    _n_243 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).set(go._internal.crypto.rsa.Rsa__bigone._bigOne);
                    _totient_244 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).set(go._internal.crypto.rsa.Rsa__bigone._bigOne);
                    _pminus1_245 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L411"
                    if ((0i64 : go.GoInt) < (_primes_234.length)) {
                        _gotoNext = 6373245i64;
                    } else {
                        _gotoNext = 6373250i64;
                    };
                } else if (__value__ == (6373160i64)) {
                    _prime_250 = _primes_234[(_iterator_6373147_246 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L412"
                    _n_243.mul(_n_243, _prime_250);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L413"
                    _pminus1_245.sub(_prime_250, go._internal.crypto.rsa.Rsa__bigone._bigOne);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L414"
                    _totient_244.mul(_totient_244, _pminus1_245);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L411"
                    _iterator_6373147_246++;
                    _gotoNext = 6373246i64;
                } else if (__value__ == (6373245i64)) {
                    _gotoNext = 6373245i64;
                    {
                        final __tmp__0 = 0i64;
                        final __tmp__1 = _primes_234[(0i64 : go.GoInt)];
                        _iterator_6373147_246 = @:binopAssign __tmp__0;
                        _prime_250 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 6373246i64;
                } else if (__value__ == (6373246i64)) {
                    //"file:///#L0"
                    if (_iterator_6373147_246 < (_primes_234.length)) {
                        _gotoNext = 6373160i64;
                    } else {
                        _gotoNext = 6373250i64;
                    };
                } else if (__value__ == (6373250i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L416"
                    if (_n_243.bitLen() != (_bits)) {
                        _gotoNext = 6373272i64;
                    } else {
                        _gotoNext = 6373482i64;
                    };
                } else if (__value__ == (6373272i64)) {
                    _gotoNext = 6372087i64;
                } else if (__value__ == (6373482i64)) {
                    (@:checkr _priv_231 ?? throw "null pointer dereference").d = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
                    _e_251 = go._internal.math.big.Big_newint.newInt(((@:checkr _priv_231 ?? throw "null pointer dereference").publicKey.e : go.GoInt64));
                    _ok_254 = (@:checkr _priv_231 ?? throw "null pointer dereference").d.modInverse(_e_251, _totient_244);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L427"
                    if (({
                        final value = _ok_254;
                        (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                    })) {
                        _gotoNext = 6373591i64;
                    } else {
                        _gotoNext = 6372087i64;
                    };
                } else if (__value__ == (6373591i64)) {
                    (@:checkr _priv_231 ?? throw "null pointer dereference").primes = _primes_234;
                    (@:checkr _priv_231 ?? throw "null pointer dereference").publicKey.n = _n_243;
                    _gotoNext = 6373649i64;
                } else if (__value__ == (6373649i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L434"
                    _priv_231.precompute();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rsa/rsa.go#L435"
                    return { _0 : _priv_231, _1 : (null : go.Error) };
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
