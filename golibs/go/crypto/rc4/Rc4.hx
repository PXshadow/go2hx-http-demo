package go.crypto.rc4;
/**
    * A Cipher is an instance of RC4 using a particular key.
    
    
    * @see https://pkg.go.dev/crypto/rc4/#Cipher
**/
@:eager typedef Cipher = go._internal.crypto.rc4.Rc4_cipher.Cipher;
/**
    
    * @see https://pkg.go.dev/crypto/rc4/#KeySizeError
**/
@:eager typedef KeySizeError = go._internal.crypto.rc4.Rc4_keysizeerror.KeySizeError;
@:eager typedef Cipher_asInterface = go._internal.crypto.rc4.Rc4_cipher_asinterface.Cipher_asInterface;
@:eager typedef CipherPointer = go._internal.crypto.rc4.Rc4_cipherpointer.CipherPointer;
@:eager typedef KeySizeError_asInterface = go._internal.crypto.rc4.Rc4_keysizeerror_asinterface.KeySizeError_asInterface;
@:eager typedef KeySizeErrorPointer = go._internal.crypto.rc4.Rc4_keysizeerrorpointer.KeySizeErrorPointer;
@:eager typedef CipherPointer_asInterface = go._internal.crypto.rc4.Rc4_cipherpointer_asinterface.CipherPointer_asInterface;
@:eager typedef CipherPointerPointer = go._internal.crypto.rc4.Rc4_cipherpointerpointer.CipherPointerPointer;
@:eager typedef KeySizeErrorPointer_asInterface = go._internal.crypto.rc4.Rc4_keysizeerrorpointer_asinterface.KeySizeErrorPointer_asInterface;
@:eager typedef KeySizeErrorPointerPointer = go._internal.crypto.rc4.Rc4_keysizeerrorpointerpointer.KeySizeErrorPointerPointer;
/**
    * Package rc4 implements RC4 encryption, as defined in Bruce Schneier's
    * Applied Cryptography.
    * 
    * RC4 is cryptographically broken and should not be used for secure
    * applications.
**/
class Rc4 {
    /**
        * NewCipher creates and returns a new Cipher. The key argument should be the
        * RC4 key, at least 1 byte and at most 256 bytes.
        * @see https://pkg.go.dev/crypto/rc4/#NewCipher
    **/
    static public inline function newCipher(_key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.rc4.Rc4_cipher.Cipher>; var _1 : go.Error; } return go._internal.crypto.rc4.Rc4_newcipher.newCipher(_key);
}
