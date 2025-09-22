package go.crypto.internal.boring;
/**
    * Enabled reports whether BoringCrypto is available.
    * When enabled is false, all functions in this package panic.
    * 
    * BoringCrypto is only available on linux/amd64 systems.
    
    
**/
var enabled : Bool = false;
/**
    
    
    
**/
var randReader : go._internal.crypto.internal.boring.Boring_t_randreader.T_randReader = 0i64;
/**
    
    
    
    * @see https://pkg.go.dev/crypto/internal/boring/#PublicKeyECDSA
**/
@:eager typedef PublicKeyECDSA = go._internal.crypto.internal.boring.Boring_publickeyecdsa.PublicKeyECDSA;
/**
    
    
    
    * @see https://pkg.go.dev/crypto/internal/boring/#PrivateKeyECDSA
**/
@:eager typedef PrivateKeyECDSA = go._internal.crypto.internal.boring.Boring_privatekeyecdsa.PrivateKeyECDSA;
/**
    
    
    
    * @see https://pkg.go.dev/crypto/internal/boring/#PublicKeyRSA
**/
@:eager typedef PublicKeyRSA = go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA;
/**
    
    
    
    * @see https://pkg.go.dev/crypto/internal/boring/#PrivateKeyRSA
**/
@:eager typedef PrivateKeyRSA = go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA;
/**
    
    
    
    * @see https://pkg.go.dev/crypto/internal/boring/#PublicKeyECDH
**/
@:eager typedef PublicKeyECDH = go._internal.crypto.internal.boring.Boring_publickeyecdh.PublicKeyECDH;
/**
    
    
    
    * @see https://pkg.go.dev/crypto/internal/boring/#PrivateKeyECDH
**/
@:eager typedef PrivateKeyECDH = go._internal.crypto.internal.boring.Boring_privatekeyecdh.PrivateKeyECDH;
/**
    * A BigInt is the raw words from a BigInt.
    * This definition allows us to avoid importing math/big.
    * Conversion between BigInt and *big.Int is in crypto/internal/boring/bbig.
    * @see https://pkg.go.dev/crypto/internal/boring/#BigInt
**/
@:eager typedef BigInt = go._internal.crypto.internal.boring.Boring_bigint.BigInt;
@:eager typedef PublicKeyECDSA_asInterface = go._internal.crypto.internal.boring.Boring_publickeyecdsa_asinterface.PublicKeyECDSA_asInterface;
@:eager typedef PublicKeyECDSAPointer = go._internal.crypto.internal.boring.Boring_publickeyecdsapointer.PublicKeyECDSAPointer;
@:eager typedef PrivateKeyECDSA_asInterface = go._internal.crypto.internal.boring.Boring_privatekeyecdsa_asinterface.PrivateKeyECDSA_asInterface;
@:eager typedef PrivateKeyECDSAPointer = go._internal.crypto.internal.boring.Boring_privatekeyecdsapointer.PrivateKeyECDSAPointer;
@:eager typedef PublicKeyRSA_asInterface = go._internal.crypto.internal.boring.Boring_publickeyrsa_asinterface.PublicKeyRSA_asInterface;
@:eager typedef PublicKeyRSAPointer = go._internal.crypto.internal.boring.Boring_publickeyrsapointer.PublicKeyRSAPointer;
@:eager typedef PrivateKeyRSA_asInterface = go._internal.crypto.internal.boring.Boring_privatekeyrsa_asinterface.PrivateKeyRSA_asInterface;
@:eager typedef PrivateKeyRSAPointer = go._internal.crypto.internal.boring.Boring_privatekeyrsapointer.PrivateKeyRSAPointer;
@:eager typedef PublicKeyECDH_asInterface = go._internal.crypto.internal.boring.Boring_publickeyecdh_asinterface.PublicKeyECDH_asInterface;
@:eager typedef PublicKeyECDHPointer = go._internal.crypto.internal.boring.Boring_publickeyecdhpointer.PublicKeyECDHPointer;
@:eager typedef PrivateKeyECDH_asInterface = go._internal.crypto.internal.boring.Boring_privatekeyecdh_asinterface.PrivateKeyECDH_asInterface;
@:eager typedef PrivateKeyECDHPointer = go._internal.crypto.internal.boring.Boring_privatekeyecdhpointer.PrivateKeyECDHPointer;
@:eager typedef BigInt_asInterface = go._internal.crypto.internal.boring.Boring_bigint_asinterface.BigInt_asInterface;
@:eager typedef BigIntPointer = go._internal.crypto.internal.boring.Boring_bigintpointer.BigIntPointer;
@:eager typedef PublicKeyECDSAPointer_asInterface = go._internal.crypto.internal.boring.Boring_publickeyecdsapointer_asinterface.PublicKeyECDSAPointer_asInterface;
@:eager typedef PublicKeyECDSAPointerPointer = go._internal.crypto.internal.boring.Boring_publickeyecdsapointerpointer.PublicKeyECDSAPointerPointer;
@:eager typedef PrivateKeyECDSAPointer_asInterface = go._internal.crypto.internal.boring.Boring_privatekeyecdsapointer_asinterface.PrivateKeyECDSAPointer_asInterface;
@:eager typedef PrivateKeyECDSAPointerPointer = go._internal.crypto.internal.boring.Boring_privatekeyecdsapointerpointer.PrivateKeyECDSAPointerPointer;
@:eager typedef PublicKeyRSAPointer_asInterface = go._internal.crypto.internal.boring.Boring_publickeyrsapointer_asinterface.PublicKeyRSAPointer_asInterface;
@:eager typedef PublicKeyRSAPointerPointer = go._internal.crypto.internal.boring.Boring_publickeyrsapointerpointer.PublicKeyRSAPointerPointer;
@:eager typedef PrivateKeyRSAPointer_asInterface = go._internal.crypto.internal.boring.Boring_privatekeyrsapointer_asinterface.PrivateKeyRSAPointer_asInterface;
@:eager typedef PrivateKeyRSAPointerPointer = go._internal.crypto.internal.boring.Boring_privatekeyrsapointerpointer.PrivateKeyRSAPointerPointer;
@:eager typedef PublicKeyECDHPointer_asInterface = go._internal.crypto.internal.boring.Boring_publickeyecdhpointer_asinterface.PublicKeyECDHPointer_asInterface;
@:eager typedef PublicKeyECDHPointerPointer = go._internal.crypto.internal.boring.Boring_publickeyecdhpointerpointer.PublicKeyECDHPointerPointer;
@:eager typedef PrivateKeyECDHPointer_asInterface = go._internal.crypto.internal.boring.Boring_privatekeyecdhpointer_asinterface.PrivateKeyECDHPointer_asInterface;
@:eager typedef PrivateKeyECDHPointerPointer = go._internal.crypto.internal.boring.Boring_privatekeyecdhpointerpointer.PrivateKeyECDHPointerPointer;
@:eager typedef BigIntPointer_asInterface = go._internal.crypto.internal.boring.Boring_bigintpointer_asinterface.BigIntPointer_asInterface;
@:eager typedef BigIntPointerPointer = go._internal.crypto.internal.boring.Boring_bigintpointerpointer.BigIntPointerPointer;
/**
    * Package boring provides access to BoringCrypto implementation functions.
    * Check the constant Enabled to find out whether BoringCrypto is available.
    * If BoringCrypto is not available, the functions in this package all panic.
**/
class Boring {
    /**
        * Unreachable marks code that should be unreachable
        * when BoringCrypto is in use. It is a no-op without BoringCrypto.
        * @see https://pkg.go.dev/crypto/internal/boring/#Unreachable
    **/
    static public inline function unreachable():Void go._internal.crypto.internal.boring.Boring_unreachable.unreachable();
    /**
        * UnreachableExceptTests marks code that should be unreachable
        * when BoringCrypto is in use. It is a no-op without BoringCrypto.
        * @see https://pkg.go.dev/crypto/internal/boring/#UnreachableExceptTests
    **/
    static public inline function unreachableExceptTests():Void go._internal.crypto.internal.boring.Boring_unreachableexcepttests.unreachableExceptTests();
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewSHA1
    **/
    static public inline function newSHA1():go._internal.hash.Hash_hash.Hash return go._internal.crypto.internal.boring.Boring_newsha1.newSHA1();
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewSHA224
    **/
    static public inline function newSHA224():go._internal.hash.Hash_hash.Hash return go._internal.crypto.internal.boring.Boring_newsha224.newSHA224();
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewSHA256
    **/
    static public inline function newSHA256():go._internal.hash.Hash_hash.Hash return go._internal.crypto.internal.boring.Boring_newsha256.newSHA256();
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewSHA384
    **/
    static public inline function newSHA384():go._internal.hash.Hash_hash.Hash return go._internal.crypto.internal.boring.Boring_newsha384.newSHA384();
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewSHA512
    **/
    static public inline function newSHA512():go._internal.hash.Hash_hash.Hash return go._internal.crypto.internal.boring.Boring_newsha512.newSHA512();
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#SHA1
    **/
    static public inline function sHA1(_0:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.internal.boring.Boring_sha1.sHA1(_0);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#SHA224
    **/
    static public inline function sHA224(_0:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.internal.boring.Boring_sha224.sHA224(_0);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#SHA256
    **/
    static public inline function sHA256(_0:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.internal.boring.Boring_sha256.sHA256(_0);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#SHA384
    **/
    static public inline function sHA384(_0:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.internal.boring.Boring_sha384.sHA384(_0);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#SHA512
    **/
    static public inline function sHA512(_0:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.internal.boring.Boring_sha512.sHA512(_0);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewHMAC
    **/
    static public inline function newHMAC(_h:() -> go._internal.hash.Hash_hash.Hash, _key:go.Slice<go.GoUInt8>):go._internal.hash.Hash_hash.Hash return go._internal.crypto.internal.boring.Boring_newhmac.newHMAC(_h, _key);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewAESCipher
    **/
    static public inline function newAESCipher(_key:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.cipher.Cipher_block.Block; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_newaescipher.newAESCipher(_key);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewGCMTLS
    **/
    static public inline function newGCMTLS(_0:go._internal.crypto.cipher.Cipher_block.Block):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_newgcmtls.newGCMTLS(_0);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#GenerateKeyECDSA
    **/
    static public inline function generateKeyECDSA(_curve:go.GoString):{ var _0 : go._internal.crypto.internal.boring.Boring_bigint.BigInt; var _1 : go._internal.crypto.internal.boring.Boring_bigint.BigInt; var _2 : go._internal.crypto.internal.boring.Boring_bigint.BigInt; var _3 : go.Error; } return go._internal.crypto.internal.boring.Boring_generatekeyecdsa.generateKeyECDSA(_curve);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewPrivateKeyECDSA
    **/
    static public inline function newPrivateKeyECDSA(_curve:go.GoString, x:BigInt, y:BigInt, d:BigInt):{ var _0 : go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyecdsa.PrivateKeyECDSA>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_newprivatekeyecdsa.newPrivateKeyECDSA(_curve, x, y, d);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewPublicKeyECDSA
    **/
    static public inline function newPublicKeyECDSA(_curve:go.GoString, x:BigInt, y:BigInt):{ var _0 : go.Ref<go._internal.crypto.internal.boring.Boring_publickeyecdsa.PublicKeyECDSA>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_newpublickeyecdsa.newPublicKeyECDSA(_curve, x, y);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#SignMarshalECDSA
    **/
    static public inline function signMarshalECDSA(_priv:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyecdsa.PrivateKeyECDSA>, _hash:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_signmarshalecdsa.signMarshalECDSA(_priv, _hash);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#VerifyECDSA
    **/
    static public inline function verifyECDSA(_pub:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyecdsa.PublicKeyECDSA>, _hash:go.Slice<go.GoUInt8>, _sig:go.Slice<go.GoUInt8>):Bool return go._internal.crypto.internal.boring.Boring_verifyecdsa.verifyECDSA(_pub, _hash, _sig);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#DecryptRSAOAEP
    **/
    static public inline function decryptRSAOAEP(_h:go._internal.hash.Hash_hash.Hash, _mgfHash:go._internal.hash.Hash_hash.Hash, _priv:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA>, _ciphertext:go.Slice<go.GoUInt8>, _label:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_decryptrsaoaep.decryptRSAOAEP(_h, _mgfHash, _priv, _ciphertext, _label);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#DecryptRSAPKCS1
    **/
    static public inline function decryptRSAPKCS1(_priv:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA>, _ciphertext:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_decryptrsapkcs1.decryptRSAPKCS1(_priv, _ciphertext);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#DecryptRSANoPadding
    **/
    static public inline function decryptRSANoPadding(_priv:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA>, _ciphertext:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_decryptrsanopadding.decryptRSANoPadding(_priv, _ciphertext);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#EncryptRSAOAEP
    **/
    static public inline function encryptRSAOAEP(_h:go._internal.hash.Hash_hash.Hash, _mgfHash:go._internal.hash.Hash_hash.Hash, _pub:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA>, _msg:go.Slice<go.GoUInt8>, _label:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_encryptrsaoaep.encryptRSAOAEP(_h, _mgfHash, _pub, _msg, _label);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#EncryptRSAPKCS1
    **/
    static public inline function encryptRSAPKCS1(_pub:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA>, _msg:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_encryptrsapkcs1.encryptRSAPKCS1(_pub, _msg);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#EncryptRSANoPadding
    **/
    static public inline function encryptRSANoPadding(_pub:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA>, _msg:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_encryptrsanopadding.encryptRSANoPadding(_pub, _msg);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#GenerateKeyRSA
    **/
    static public inline function generateKeyRSA(_bits:go.GoInt):{ var _0 : go._internal.crypto.internal.boring.Boring_bigint.BigInt; var _1 : go._internal.crypto.internal.boring.Boring_bigint.BigInt; var _2 : go._internal.crypto.internal.boring.Boring_bigint.BigInt; var _3 : go._internal.crypto.internal.boring.Boring_bigint.BigInt; var _4 : go._internal.crypto.internal.boring.Boring_bigint.BigInt; var _5 : go._internal.crypto.internal.boring.Boring_bigint.BigInt; var _6 : go._internal.crypto.internal.boring.Boring_bigint.BigInt; var _7 : go._internal.crypto.internal.boring.Boring_bigint.BigInt; var _8 : go.Error; } return go._internal.crypto.internal.boring.Boring_generatekeyrsa.generateKeyRSA(_bits);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewPrivateKeyRSA
    **/
    static public inline function newPrivateKeyRSA(n:BigInt, e:BigInt, d:BigInt, p:BigInt, q:BigInt, dp:BigInt, dq:BigInt, qinv:BigInt):{ var _0 : go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_newprivatekeyrsa.newPrivateKeyRSA(n, e, d, p, q, dp, dq, qinv);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewPublicKeyRSA
    **/
    static public inline function newPublicKeyRSA(n:BigInt, e:BigInt):{ var _0 : go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_newpublickeyrsa.newPublicKeyRSA(n, e);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#SignRSAPKCS1v15
    **/
    static public inline function signRSAPKCS1v15(_priv:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA>, _h:go._internal.crypto.Crypto_hash.Hash, _hashed:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_signrsapkcs1v15.signRSAPKCS1v15(_priv, _h, _hashed);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#SignRSAPSS
    **/
    static public inline function signRSAPSS(_priv:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyrsa.PrivateKeyRSA>, _h:go._internal.crypto.Crypto_hash.Hash, _hashed:go.Slice<go.GoUInt8>, _saltLen:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_signrsapss.signRSAPSS(_priv, _h, _hashed, _saltLen);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#VerifyRSAPKCS1v15
    **/
    static public inline function verifyRSAPKCS1v15(_pub:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA>, _h:go._internal.crypto.Crypto_hash.Hash, _hashed:go.Slice<go.GoUInt8>, _sig:go.Slice<go.GoUInt8>):go.Error return go._internal.crypto.internal.boring.Boring_verifyrsapkcs1v15.verifyRSAPKCS1v15(_pub, _h, _hashed, _sig);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#VerifyRSAPSS
    **/
    static public inline function verifyRSAPSS(_pub:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyrsa.PublicKeyRSA>, _h:go._internal.crypto.Crypto_hash.Hash, _hashed:go.Slice<go.GoUInt8>, _sig:go.Slice<go.GoUInt8>, _saltLen:go.GoInt):go.Error return go._internal.crypto.internal.boring.Boring_verifyrsapss.verifyRSAPSS(_pub, _h, _hashed, _sig, _saltLen);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#ECDH
    **/
    static public inline function eCDH(_0:go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyecdh.PrivateKeyECDH>, _1:go.Ref<go._internal.crypto.internal.boring.Boring_publickeyecdh.PublicKeyECDH>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_ecdh.eCDH(_0, _1);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#GenerateKeyECDH
    **/
    static public inline function generateKeyECDH(_0:go.GoString):{ var _0 : go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyecdh.PrivateKeyECDH>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } return go._internal.crypto.internal.boring.Boring_generatekeyecdh.generateKeyECDH(_0);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewPrivateKeyECDH
    **/
    static public inline function newPrivateKeyECDH(_0:go.GoString, _1:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.boring.Boring_privatekeyecdh.PrivateKeyECDH>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_newprivatekeyecdh.newPrivateKeyECDH(_0, _1);
    /**
        
        * @see https://pkg.go.dev/crypto/internal/boring/#NewPublicKeyECDH
    **/
    static public inline function newPublicKeyECDH(_0:go.GoString, _1:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.boring.Boring_publickeyecdh.PublicKeyECDH>; var _1 : go.Error; } return go._internal.crypto.internal.boring.Boring_newpublickeyecdh.newPublicKeyECDH(_0, _1);
}
