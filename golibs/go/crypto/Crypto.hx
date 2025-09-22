package go.crypto;
/**
    
    
    * import golang.org/x/crypto/md4
**/
var mD4 : Hash = 1i64;
/**
    
    
    * import crypto/md5
**/
var mD5 : Hash = 2i64;
/**
    
    
    * import crypto/sha1
**/
var sHA1 : Hash = 3i64;
/**
    
    
    * import crypto/sha256
**/
var sHA224 : Hash = 4i64;
/**
    
    
    * import crypto/sha256
**/
var sHA256 : Hash = 5i64;
/**
    
    
    * import crypto/sha512
**/
var sHA384 : Hash = 6i64;
/**
    
    
    * import crypto/sha512
**/
var sHA512 : Hash = 7i64;
/**
    
    
    * no implementation; MD5+SHA1 used for TLS RSA
**/
var mD5SHA1 : Hash = 8i64;
/**
    
    
    * import golang.org/x/crypto/ripemd160
**/
var rIPEMD160 : Hash = 9i64;
/**
    
    
    * import golang.org/x/crypto/sha3
**/
var sHA3_224 : Hash = 10i64;
/**
    
    
    * import golang.org/x/crypto/sha3
**/
var sHA3_256 : Hash = 11i64;
/**
    
    
    * import golang.org/x/crypto/sha3
**/
var sHA3_384 : Hash = 12i64;
/**
    
    
    * import golang.org/x/crypto/sha3
**/
var sHA3_512 : Hash = 13i64;
/**
    
    
    * import crypto/sha512
**/
var sHA512_224 : Hash = 14i64;
/**
    
    
    * import crypto/sha512
**/
var sHA512_256 : Hash = 15i64;
/**
    
    
    * import golang.org/x/crypto/blake2s
**/
var bLAKE2s_256 : Hash = 16i64;
/**
    
    
    * import golang.org/x/crypto/blake2b
**/
var bLAKE2b_256 : Hash = 17i64;
/**
    
    
    * import golang.org/x/crypto/blake2b
**/
var bLAKE2b_384 : Hash = 18i64;
/**
    
    
    * import golang.org/x/crypto/blake2b
**/
var bLAKE2b_512 : Hash = 19i64;
/**
    * Signer is an interface for an opaque private key that can be used for
    * signing operations. For example, an RSA key kept in a hardware module.
    
    
    * @see https://pkg.go.dev/crypto/#Signer
**/
@:eager typedef Signer = go._internal.crypto.Crypto_signer.Signer;
/**
    * SignerOpts contains options for signing with a Signer.
    
    
    * @see https://pkg.go.dev/crypto/#SignerOpts
**/
@:eager typedef SignerOpts = go._internal.crypto.Crypto_signeropts.SignerOpts;
/**
    * Decrypter is an interface for an opaque private key that can be used for
    * asymmetric decryption operations. An example would be an RSA key
    * kept in a hardware module.
    
    
    * @see https://pkg.go.dev/crypto/#Decrypter
**/
@:eager typedef Decrypter = go._internal.crypto.Crypto_decrypter.Decrypter;
/**
    * Hash identifies a cryptographic hash function that is implemented in another
    * package.
    * @see https://pkg.go.dev/crypto/#Hash
**/
@:eager typedef Hash = go._internal.crypto.Crypto_hash.Hash;
/**
    * PublicKey represents a public key using an unspecified algorithm.
    * 
    * Although this type is an empty interface for backwards compatibility reasons,
    * all public key types in the standard library implement the following interface
    * 
    * 	interface{
    * 	    Equal(x crypto.PublicKey) bool
    * 	}
    * 
    * which can be used for increased type safety within applications.
    * @see https://pkg.go.dev/crypto/#PublicKey
**/
@:eager typedef PublicKey = go._internal.crypto.Crypto_publickey.PublicKey;
/**
    * PrivateKey represents a private key using an unspecified algorithm.
    * 
    * Although this type is an empty interface for backwards compatibility reasons,
    * all private key types in the standard library implement the following interface
    * 
    * 	interface{
    * 	    Public() crypto.PublicKey
    * 	    Equal(x crypto.PrivateKey) bool
    * 	}
    * 
    * as well as purpose-specific interfaces such as Signer and Decrypter, which
    * can be used for increased type safety within applications.
    * @see https://pkg.go.dev/crypto/#PrivateKey
**/
@:eager typedef PrivateKey = go._internal.crypto.Crypto_privatekey.PrivateKey;
/**
    
    * @see https://pkg.go.dev/crypto/#DecrypterOpts
**/
@:eager typedef DecrypterOpts = go._internal.crypto.Crypto_decrypteropts.DecrypterOpts;
@:eager typedef Hash_asInterface = go._internal.crypto.Crypto_hash_asinterface.Hash_asInterface;
@:eager typedef HashPointer = go._internal.crypto.Crypto_hashpointer.HashPointer;
@:eager typedef PublicKey_asInterface = go._internal.crypto.Crypto_publickey_asinterface.PublicKey_asInterface;
@:eager typedef PublicKeyPointer = go._internal.crypto.Crypto_publickeypointer.PublicKeyPointer;
@:eager typedef PrivateKey_asInterface = go._internal.crypto.Crypto_privatekey_asinterface.PrivateKey_asInterface;
@:eager typedef PrivateKeyPointer = go._internal.crypto.Crypto_privatekeypointer.PrivateKeyPointer;
@:eager typedef DecrypterOpts_asInterface = go._internal.crypto.Crypto_decrypteropts_asinterface.DecrypterOpts_asInterface;
@:eager typedef DecrypterOptsPointer = go._internal.crypto.Crypto_decrypteroptspointer.DecrypterOptsPointer;
@:eager typedef HashPointer_asInterface = go._internal.crypto.Crypto_hashpointer_asinterface.HashPointer_asInterface;
@:eager typedef HashPointerPointer = go._internal.crypto.Crypto_hashpointerpointer.HashPointerPointer;
@:eager typedef PublicKeyPointer_asInterface = go._internal.crypto.Crypto_publickeypointer_asinterface.PublicKeyPointer_asInterface;
@:eager typedef PublicKeyPointerPointer = go._internal.crypto.Crypto_publickeypointerpointer.PublicKeyPointerPointer;
@:eager typedef PrivateKeyPointer_asInterface = go._internal.crypto.Crypto_privatekeypointer_asinterface.PrivateKeyPointer_asInterface;
@:eager typedef PrivateKeyPointerPointer = go._internal.crypto.Crypto_privatekeypointerpointer.PrivateKeyPointerPointer;
@:eager typedef DecrypterOptsPointer_asInterface = go._internal.crypto.Crypto_decrypteroptspointer_asinterface.DecrypterOptsPointer_asInterface;
@:eager typedef DecrypterOptsPointerPointer = go._internal.crypto.Crypto_decrypteroptspointerpointer.DecrypterOptsPointerPointer;
/**
    * Package crypto collects common cryptographic constants.
**/
class Crypto {
    /**
        * RegisterHash registers a function that returns a new instance of the given
        * hash function. This is intended to be called from the init function in
        * packages that implement hash functions.
        * @see https://pkg.go.dev/crypto/#RegisterHash
    **/
    static public inline function registerHash(_h:Hash, _f:() -> go._internal.hash.Hash_hash.Hash):Void go._internal.crypto.Crypto_registerhash.registerHash(_h, _f);
}
