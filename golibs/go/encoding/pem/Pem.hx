package go.encoding.pem;
/**
    * A Block represents a PEM encoded structure.
    * 
    * The encoded form is:
    * 
    * 	-----BEGIN Type-----
    * 	Headers
    * 	base64-encoded Bytes
    * 	-----END Type-----
    * 
    * where Headers is a possibly empty sequence of Key: Value lines.
    
    
    * @see https://pkg.go.dev/encoding/pem/#Block
**/
@:eager typedef Block = go._internal.encoding.pem.Pem_block.Block;
@:eager typedef Block_asInterface = go._internal.encoding.pem.Pem_block_asinterface.Block_asInterface;
@:eager typedef BlockPointer = go._internal.encoding.pem.Pem_blockpointer.BlockPointer;
@:eager typedef BlockPointer_asInterface = go._internal.encoding.pem.Pem_blockpointer_asinterface.BlockPointer_asInterface;
@:eager typedef BlockPointerPointer = go._internal.encoding.pem.Pem_blockpointerpointer.BlockPointerPointer;
/**
    * Package pem implements the PEM data encoding, which originated in Privacy
    * Enhanced Mail. The most common use of PEM encoding today is in TLS keys and
    * certificates. See RFC 1421.
**/
class Pem {
    /**
        * Decode will find the next PEM formatted block (certificate, private key
        * etc) in the input. It returns that block and the remainder of the input. If
        * no PEM data is found, p is nil and the whole of the input is returned in
        * rest.
        * @see https://pkg.go.dev/encoding/pem/#Decode
    **/
    static public inline function decode(_data:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.encoding.pem.Pem_block.Block>; var _1 : go.Slice<go.GoUInt8>; } return go._internal.encoding.pem.Pem_decode.decode(_data);
    /**
        * Encode writes the PEM encoding of b to out.
        * @see https://pkg.go.dev/encoding/pem/#Encode
    **/
    static public inline function encode(_out:go._internal.io.Io_writer.Writer, _b:go.Ref<go._internal.encoding.pem.Pem_block.Block>):go.Error return go._internal.encoding.pem.Pem_encode.encode(_out, _b);
    /**
        * EncodeToMemory returns the PEM encoding of b.
        * 
        * If b has invalid headers and cannot be encoded,
        * EncodeToMemory returns nil. If it is important to
        * report details about this error case, use Encode instead.
        * @see https://pkg.go.dev/encoding/pem/#EncodeToMemory
    **/
    static public inline function encodeToMemory(_b:go.Ref<go._internal.encoding.pem.Pem_block.Block>):go.Slice<go.GoUInt8> return go._internal.encoding.pem.Pem_encodetomemory.encodeToMemory(_b);
}
