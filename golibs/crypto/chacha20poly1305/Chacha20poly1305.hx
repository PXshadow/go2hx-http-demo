package crypto.chacha20poly1305;
/**
    * KeySize is the size of the key used by this AEAD, in bytes.
    
    
**/
var keySize : go.GoUInt64 = 32i64;
/**
    * NonceSize is the size of the nonce used with the standard variant of this
    * AEAD, in bytes.
    * 
    * Note that this is too short to be safely generated at random if the same
    * key is reused more than 2³² times.
    
    
**/
var nonceSize : go.GoUInt64 = 12i64;
/**
    * NonceSizeX is the size of the nonce used with the XChaCha20-Poly1305
    * variant of this AEAD, in bytes.
    
    
**/
var nonceSizeX : go.GoUInt64 = 24i64;
/**
    * Overhead is the size of the Poly1305 authentication tag, and the
    * difference between a ciphertext length and its plaintext.
    
    
**/
var overhead : go.GoUInt64 = 16i64;
/**
    * Package chacha20poly1305 implements the ChaCha20-Poly1305 AEAD and its
    * extended nonce variant XChaCha20-Poly1305, as specified in RFC 8439 and
    * draft-irtf-cfrg-xchacha-01.
**/
class Chacha20poly1305 {
    /**
        * New returns a ChaCha20-Poly1305 AEAD that uses the given 256-bit key.
        * @see https://pkg.go.dev/angdotorg/x/crypto/chacha20poly1305/#New_
    **/
    static public inline function new_(_key:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } return _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_new_.new_(_key);
    /**
        * NewX returns a XChaCha20-Poly1305 AEAD that uses the given 256-bit key.
        * 
        * XChaCha20-Poly1305 is a ChaCha20-Poly1305 variant that takes a longer nonce,
        * suitable to be generated randomly without risk of collisions. It should be
        * preferred when nonce uniqueness cannot be trivially ensured, or whenever
        * nonces are randomly generated.
        * @see https://pkg.go.dev/angdotorg/x/crypto/chacha20poly1305/#NewX
    **/
    static public inline function newX(_key:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } return _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305_newx.newX(_key);
}
