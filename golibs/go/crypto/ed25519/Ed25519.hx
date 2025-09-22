package go.crypto.ed25519;
/**
    * PublicKeySize is the size, in bytes, of public keys as used in this package.
    
    
**/
var publicKeySize : go.GoUInt64 = 32i64;
/**
    * PrivateKeySize is the size, in bytes, of private keys as used in this package.
    
    
**/
var privateKeySize : go.GoUInt64 = 64i64;
/**
    * SignatureSize is the size, in bytes, of signatures generated and verified by this package.
    
    
**/
var signatureSize : go.GoUInt64 = 64i64;
/**
    * SeedSize is the size, in bytes, of private key seeds. These are the private key representations used by RFC 8032.
    
    
**/
var seedSize : go.GoUInt64 = 32i64;
/**
    * Options can be used with [PrivateKey.Sign] or [VerifyWithOptions]
    * to select Ed25519 variants.
    
    
    * @see https://pkg.go.dev/crypto/ed25519/#Options
**/
@:eager typedef Options = go._internal.crypto.ed25519.Ed25519_options.Options;
/**
    * PublicKey is the type of Ed25519 public keys.
    * @see https://pkg.go.dev/crypto/ed25519/#PublicKey
**/
@:eager typedef PublicKey = go._internal.crypto.ed25519.Ed25519_publickey.PublicKey;
/**
    * PrivateKey is the type of Ed25519 private keys. It implements [crypto.Signer].
    * @see https://pkg.go.dev/crypto/ed25519/#PrivateKey
**/
@:eager typedef PrivateKey = go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey;
@:eager typedef Options_asInterface = go._internal.crypto.ed25519.Ed25519_options_asinterface.Options_asInterface;
@:eager typedef OptionsPointer = go._internal.crypto.ed25519.Ed25519_optionspointer.OptionsPointer;
@:eager typedef PublicKey_asInterface = go._internal.crypto.ed25519.Ed25519_publickey_asinterface.PublicKey_asInterface;
@:eager typedef PublicKeyPointer = go._internal.crypto.ed25519.Ed25519_publickeypointer.PublicKeyPointer;
@:eager typedef PrivateKey_asInterface = go._internal.crypto.ed25519.Ed25519_privatekey_asinterface.PrivateKey_asInterface;
@:eager typedef PrivateKeyPointer = go._internal.crypto.ed25519.Ed25519_privatekeypointer.PrivateKeyPointer;
@:eager typedef OptionsPointer_asInterface = go._internal.crypto.ed25519.Ed25519_optionspointer_asinterface.OptionsPointer_asInterface;
@:eager typedef OptionsPointerPointer = go._internal.crypto.ed25519.Ed25519_optionspointerpointer.OptionsPointerPointer;
@:eager typedef PublicKeyPointer_asInterface = go._internal.crypto.ed25519.Ed25519_publickeypointer_asinterface.PublicKeyPointer_asInterface;
@:eager typedef PublicKeyPointerPointer = go._internal.crypto.ed25519.Ed25519_publickeypointerpointer.PublicKeyPointerPointer;
@:eager typedef PrivateKeyPointer_asInterface = go._internal.crypto.ed25519.Ed25519_privatekeypointer_asinterface.PrivateKeyPointer_asInterface;
@:eager typedef PrivateKeyPointerPointer = go._internal.crypto.ed25519.Ed25519_privatekeypointerpointer.PrivateKeyPointerPointer;
/**
    * Package ed25519 implements the Ed25519 signature algorithm. See
    * https://ed25519.cr.yp.to/.
    * 
    * These functions are also compatible with the “Ed25519” function defined in
    * RFC 8032. However, unlike RFC 8032's formulation, this package's private key
    * representation includes a public key suffix to make multiple signing
    * operations with the same key more efficient. This package refers to the RFC
    * 8032 private key as the “seed”.
**/
class Ed25519 {
    /**
        * GenerateKey generates a public/private key pair using entropy from rand.
        * If rand is nil, [crypto/rand.Reader] will be used.
        * 
        * The output of this function is deterministic, and equivalent to reading
        * [SeedSize] bytes from rand, and passing them to [NewKeyFromSeed].
        * @see https://pkg.go.dev/crypto/ed25519/#GenerateKey
    **/
    static public inline function generateKey(_rand:go._internal.io.Io_reader.Reader):{ var _0 : go._internal.crypto.ed25519.Ed25519_publickey.PublicKey; var _1 : go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey; var _2 : go.Error; } return go._internal.crypto.ed25519.Ed25519_generatekey.generateKey(_rand);
    /**
        * NewKeyFromSeed calculates a private key from a seed. It will panic if
        * len(seed) is not [SeedSize]. This function is provided for interoperability
        * with RFC 8032. RFC 8032's private keys correspond to seeds in this
        * package.
        * @see https://pkg.go.dev/crypto/ed25519/#NewKeyFromSeed
    **/
    static public inline function newKeyFromSeed(_seed:go.Slice<go.GoUInt8>):go._internal.crypto.ed25519.Ed25519_privatekey.PrivateKey return go._internal.crypto.ed25519.Ed25519_newkeyfromseed.newKeyFromSeed(_seed);
    /**
        * Sign signs the message with privateKey and returns a signature. It will
        * panic if len(privateKey) is not [PrivateKeySize].
        * @see https://pkg.go.dev/crypto/ed25519/#Sign
    **/
    static public inline function sign(_privateKey:PrivateKey, _message:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.crypto.ed25519.Ed25519_sign.sign(_privateKey, _message);
    /**
        * Verify reports whether sig is a valid signature of message by publicKey. It
        * will panic if len(publicKey) is not [PublicKeySize].
        * @see https://pkg.go.dev/crypto/ed25519/#Verify
    **/
    static public inline function verify(_publicKey:PublicKey, _message:go.Slice<go.GoUInt8>, _sig:go.Slice<go.GoUInt8>):Bool return go._internal.crypto.ed25519.Ed25519_verify.verify(_publicKey, _message, _sig);
    /**
        * VerifyWithOptions reports whether sig is a valid signature of message by
        * publicKey. A valid signature is indicated by returning a nil error. It will
        * panic if len(publicKey) is not [PublicKeySize].
        * 
        * If opts.Hash is [crypto.SHA512], the pre-hashed variant Ed25519ph is used and
        * message is expected to be a SHA-512 hash, otherwise opts.Hash must be
        * [crypto.Hash](0) and the message must not be hashed, as Ed25519 performs two
        * passes over messages to be signed.
        * @see https://pkg.go.dev/crypto/ed25519/#VerifyWithOptions
    **/
    static public inline function verifyWithOptions(_publicKey:PublicKey, _message:go.Slice<go.GoUInt8>, _sig:go.Slice<go.GoUInt8>, _opts:go.Ref<go._internal.crypto.ed25519.Ed25519_options.Options>):go.Error return go._internal.crypto.ed25519.Ed25519_verifywithoptions.verifyWithOptions(_publicKey, _message, _sig, _opts);
}
