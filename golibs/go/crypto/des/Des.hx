package go.crypto.des;
/**
    * The DES block size in bytes.
    
    
**/
var blockSize : go.GoUInt64 = 8i64;
/**
    
    * @see https://pkg.go.dev/crypto/des/#KeySizeError
**/
@:eager typedef KeySizeError = go._internal.crypto.des.Des_keysizeerror.KeySizeError;
@:eager typedef KeySizeError_asInterface = go._internal.crypto.des.Des_keysizeerror_asinterface.KeySizeError_asInterface;
@:eager typedef KeySizeErrorPointer = go._internal.crypto.des.Des_keysizeerrorpointer.KeySizeErrorPointer;
@:eager typedef KeySizeErrorPointer_asInterface = go._internal.crypto.des.Des_keysizeerrorpointer_asinterface.KeySizeErrorPointer_asInterface;
@:eager typedef KeySizeErrorPointerPointer = go._internal.crypto.des.Des_keysizeerrorpointerpointer.KeySizeErrorPointerPointer;
/**
    * Package des implements the Data Encryption Standard (DES) and the
    * Triple Data Encryption Algorithm (TDEA) as defined
    * in U.S. Federal Information Processing Standards Publication 46-3.
    * 
    * DES is cryptographically broken and should not be used for secure
    * applications.
**/
class Des {
    /**
        * NewCipher creates and returns a new cipher.Block.
        * @see https://pkg.go.dev/crypto/des/#NewCipher
    **/
    static public inline function newCipher(_key:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.cipher.Cipher_block.Block; var _1 : go.Error; } return go._internal.crypto.des.Des_newcipher.newCipher(_key);
    /**
        * NewTripleDESCipher creates and returns a new cipher.Block.
        * @see https://pkg.go.dev/crypto/des/#NewTripleDESCipher
    **/
    static public inline function newTripleDESCipher(_key:go.Slice<go.GoUInt8>):{ var _0 : go._internal.crypto.cipher.Cipher_block.Block; var _1 : go.Error; } return go._internal.crypto.des.Des_newtripledescipher.newTripleDESCipher(_key);
}
