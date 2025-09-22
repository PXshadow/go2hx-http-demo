package go.crypto.cipher;
/**
    * A Block represents an implementation of block cipher
    * using a given key. It provides the capability to encrypt
    * or decrypt individual blocks. The mode implementations
    * extend that capability to streams of blocks.
    
    
    * @see https://pkg.go.dev/crypto/cipher/#Block
**/
@:eager typedef Block = go._internal.crypto.cipher.Cipher_block.Block;
/**
    * A Stream represents a stream cipher.
    
    
    * @see https://pkg.go.dev/crypto/cipher/#Stream
**/
@:eager typedef Stream = go._internal.crypto.cipher.Cipher_stream.Stream;
/**
    * A BlockMode represents a block cipher running in a block-based mode (CBC,
    * ECB etc).
    
    
    * @see https://pkg.go.dev/crypto/cipher/#BlockMode
**/
@:eager typedef BlockMode = go._internal.crypto.cipher.Cipher_blockmode.BlockMode;
/**
    * AEAD is a cipher mode providing authenticated encryption with associated
    * data. For a description of the methodology, see
    * https://en.wikipedia.org/wiki/Authenticated_encryption.
    
    
    * @see https://pkg.go.dev/crypto/cipher/#AEAD
**/
@:eager typedef AEAD = go._internal.crypto.cipher.Cipher_aead.AEAD;
/**
    * StreamReader wraps a Stream into an io.Reader. It calls XORKeyStream
    * to process each slice of data which passes through.
    
    
    * @see https://pkg.go.dev/crypto/cipher/#StreamReader
**/
@:eager typedef StreamReader = go._internal.crypto.cipher.Cipher_streamreader.StreamReader;
/**
    * StreamWriter wraps a Stream into an io.Writer. It calls XORKeyStream
    * to process each slice of data which passes through. If any Write call
    * returns short then the StreamWriter is out of sync and must be discarded.
    * A StreamWriter has no internal buffering; Close does not need
    * to be called to flush write data.
    
    
    * @see https://pkg.go.dev/crypto/cipher/#StreamWriter
**/
@:eager typedef StreamWriter = go._internal.crypto.cipher.Cipher_streamwriter.StreamWriter;
@:eager typedef StreamReader_asInterface = go._internal.crypto.cipher.Cipher_streamreader_asinterface.StreamReader_asInterface;
@:eager typedef StreamReaderPointer = go._internal.crypto.cipher.Cipher_streamreaderpointer.StreamReaderPointer;
@:eager typedef StreamWriter_asInterface = go._internal.crypto.cipher.Cipher_streamwriter_asinterface.StreamWriter_asInterface;
@:eager typedef StreamWriterPointer = go._internal.crypto.cipher.Cipher_streamwriterpointer.StreamWriterPointer;
@:eager typedef StreamReaderPointer_asInterface = go._internal.crypto.cipher.Cipher_streamreaderpointer_asinterface.StreamReaderPointer_asInterface;
@:eager typedef StreamReaderPointerPointer = go._internal.crypto.cipher.Cipher_streamreaderpointerpointer.StreamReaderPointerPointer;
@:eager typedef StreamWriterPointer_asInterface = go._internal.crypto.cipher.Cipher_streamwriterpointer_asinterface.StreamWriterPointer_asInterface;
@:eager typedef StreamWriterPointerPointer = go._internal.crypto.cipher.Cipher_streamwriterpointerpointer.StreamWriterPointerPointer;
/**
    * Package cipher implements standard block cipher modes that can be wrapped
    * around low-level block cipher implementations.
    * See https://csrc.nist.gov/groups/ST/toolkit/BCM/current_modes.html
    * and NIST Special Publication 800-38A.
**/
class Cipher {
    /**
        * NewCBCEncrypter returns a BlockMode which encrypts in cipher block chaining
        * mode, using the given Block. The length of iv must be the same as the
        * Block's block size.
        * @see https://pkg.go.dev/crypto/cipher/#NewCBCEncrypter
    **/
    static public inline function newCBCEncrypter(_b:Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_blockmode.BlockMode return go._internal.crypto.cipher.Cipher_newcbcencrypter.newCBCEncrypter(_b, _iv);
    /**
        * NewCBCDecrypter returns a BlockMode which decrypts in cipher block chaining
        * mode, using the given Block. The length of iv must be the same as the
        * Block's block size and must match the iv used to encrypt the data.
        * @see https://pkg.go.dev/crypto/cipher/#NewCBCDecrypter
    **/
    static public inline function newCBCDecrypter(_b:Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_blockmode.BlockMode return go._internal.crypto.cipher.Cipher_newcbcdecrypter.newCBCDecrypter(_b, _iv);
    /**
        * NewCFBEncrypter returns a Stream which encrypts with cipher feedback mode,
        * using the given Block. The iv must be the same length as the Block's block
        * size.
        * @see https://pkg.go.dev/crypto/cipher/#NewCFBEncrypter
    **/
    static public inline function newCFBEncrypter(_block:Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_stream.Stream return go._internal.crypto.cipher.Cipher_newcfbencrypter.newCFBEncrypter(_block, _iv);
    /**
        * NewCFBDecrypter returns a Stream which decrypts with cipher feedback mode,
        * using the given Block. The iv must be the same length as the Block's block
        * size.
        * @see https://pkg.go.dev/crypto/cipher/#NewCFBDecrypter
    **/
    static public inline function newCFBDecrypter(_block:Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_stream.Stream return go._internal.crypto.cipher.Cipher_newcfbdecrypter.newCFBDecrypter(_block, _iv);
    /**
        * NewCTR returns a Stream which encrypts/decrypts using the given Block in
        * counter mode. The length of iv must be the same as the Block's block size.
        * @see https://pkg.go.dev/crypto/cipher/#NewCTR
    **/
    static public inline function newCTR(_block:Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_stream.Stream return go._internal.crypto.cipher.Cipher_newctr.newCTR(_block, _iv);
    /**
        * NewGCM returns the given 128-bit, block cipher wrapped in Galois Counter Mode
        * with the standard nonce length.
        * 
        * In general, the GHASH operation performed by this implementation of GCM is not constant-time.
        * An exception is when the underlying Block was created by aes.NewCipher
        * on systems with hardware support for AES. See the crypto/aes package documentation for details.
        * @see https://pkg.go.dev/crypto/cipher/#NewGCM
    **/
    static public inline function newGCM(_cipher:Block):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } return go._internal.crypto.cipher.Cipher_newgcm.newGCM(_cipher);
    /**
        * NewGCMWithNonceSize returns the given 128-bit, block cipher wrapped in Galois
        * Counter Mode, which accepts nonces of the given length. The length must not
        * be zero.
        * 
        * Only use this function if you require compatibility with an existing
        * cryptosystem that uses non-standard nonce lengths. All other users should use
        * NewGCM, which is faster and more resistant to misuse.
        * @see https://pkg.go.dev/crypto/cipher/#NewGCMWithNonceSize
    **/
    static public inline function newGCMWithNonceSize(_cipher:Block, _size:go.GoInt):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } return go._internal.crypto.cipher.Cipher_newgcmwithnoncesize.newGCMWithNonceSize(_cipher, _size);
    /**
        * NewGCMWithTagSize returns the given 128-bit, block cipher wrapped in Galois
        * Counter Mode, which generates tags with the given length.
        * 
        * Tag sizes between 12 and 16 bytes are allowed.
        * 
        * Only use this function if you require compatibility with an existing
        * cryptosystem that uses non-standard tag lengths. All other users should use
        * NewGCM, which is more resistant to misuse.
        * @see https://pkg.go.dev/crypto/cipher/#NewGCMWithTagSize
    **/
    static public inline function newGCMWithTagSize(_cipher:Block, _tagSize:go.GoInt):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } return go._internal.crypto.cipher.Cipher_newgcmwithtagsize.newGCMWithTagSize(_cipher, _tagSize);
    /**
        * NewOFB returns a Stream that encrypts or decrypts using the block cipher b
        * in output feedback mode. The initialization vector iv's length must be equal
        * to b's block size.
        * @see https://pkg.go.dev/crypto/cipher/#NewOFB
    **/
    static public inline function newOFB(_b:Block, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_stream.Stream return go._internal.crypto.cipher.Cipher_newofb.newOFB(_b, _iv);
}
