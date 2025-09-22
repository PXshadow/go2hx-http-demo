package crypto.chacha20;
/**
    * KeySize is the size of the key used by this cipher, in bytes.
    
    
**/
var keySize : go.GoUInt64 = 32i64;
/**
    * NonceSize is the size of the nonce used with the standard variant of this
    * cipher, in bytes.
    * 
    * Note that this is too short to be safely generated at random if the same
    * key is reused more than 2³² times.
    
    
**/
var nonceSize : go.GoUInt64 = 12i64;
/**
    * NonceSizeX is the size of the nonce used with the XChaCha20 variant of
    * this cipher, in bytes.
    
    
**/
var nonceSizeX : go.GoUInt64 = 24i64;
/**
    * Cipher is a stateful instance of ChaCha20 or XChaCha20 using a particular key
    * and nonce. A *Cipher implements the cipher.Stream interface.
    
    
    * @see https://pkg.go.dev/angdotorg/x/crypto/chacha20/#Cipher
**/
@:eager typedef Cipher = _internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher;
@:eager typedef Cipher_asInterface = _internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher_asinterface.Cipher_asInterface;
@:eager typedef CipherPointer = _internal.golangdotorg.x.crypto.chacha20.Chacha20_cipherpointer.CipherPointer;
@:eager typedef CipherPointer_asInterface = _internal.golangdotorg.x.crypto.chacha20.Chacha20_cipherpointer_asinterface.CipherPointer_asInterface;
@:eager typedef CipherPointerPointer = _internal.golangdotorg.x.crypto.chacha20.Chacha20_cipherpointerpointer.CipherPointerPointer;
/**
    * Package chacha20 implements the ChaCha20 and XChaCha20 encryption algorithms
    * as specified in RFC 8439 and draft-irtf-cfrg-xchacha-01.
**/
class Chacha20 {
    /**
        * NewUnauthenticatedCipher creates a new ChaCha20 stream cipher with the given
        * 32 bytes key and a 12 or 24 bytes nonce. If a nonce of 24 bytes is provided,
        * the XChaCha20 construction will be used. It returns an error if key or nonce
        * have any other length.
        * 
        * Note that ChaCha20, like all stream ciphers, is not authenticated and allows
        * attackers to silently tamper with the plaintext. For this reason, it is more
        * appropriate as a building block than as a standalone encryption mechanism.
        * Instead, consider using package golang.org/x/crypto/chacha20poly1305.
        * @see https://pkg.go.dev/angdotorg/x/crypto/chacha20/#NewUnauthenticatedCipher
    **/
    static public inline function newUnauthenticatedCipher(_key:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher>; var _1 : go.Error; } return _internal.golangdotorg.x.crypto.chacha20.Chacha20_newunauthenticatedcipher.newUnauthenticatedCipher(_key, _nonce);
    /**
        * HChaCha20 uses the ChaCha20 core to generate a derived key from a 32 bytes
        * key and a 16 bytes nonce. It returns an error if key or nonce have any other
        * length. It is used as part of the XChaCha20 construction.
        * @see https://pkg.go.dev/angdotorg/x/crypto/chacha20/#HChaCha20
    **/
    static public inline function hChaCha20(_key:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return _internal.golangdotorg.x.crypto.chacha20.Chacha20_hchacha20.hChaCha20(_key, _nonce);
}
