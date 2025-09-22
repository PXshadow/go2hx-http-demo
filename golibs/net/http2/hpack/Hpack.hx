package net.http2.hpack;
/**
    * ErrStringLength is returned by Decoder.Write when the max string length
    * (as configured by Decoder.SetMaxStringLength) would be violated.
    
    
**/
var errStringLength(get, set) : go.Error;
private function get_errStringLength():go.Error return _internal.golangdotorg.x.net.http2.hpack.Hpack_errstringlength.errStringLength;
private function set_errStringLength(v:go.Error):go.Error {
    _internal.golangdotorg.x.net.http2.hpack.Hpack_errstringlength.errStringLength = v;
    return v;
}
/**
    * ErrInvalidHuffman is returned for errors found decoding
    * Huffman-encoded strings.
    
    
**/
var errInvalidHuffman(get, set) : go.Error;
private function get_errInvalidHuffman():go.Error return _internal.golangdotorg.x.net.http2.hpack.Hpack_errinvalidhuffman.errInvalidHuffman;
private function set_errInvalidHuffman(v:go.Error):go.Error {
    _internal.golangdotorg.x.net.http2.hpack.Hpack_errinvalidhuffman.errInvalidHuffman = v;
    return v;
}
/**
    
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/http2/hpack/#Encoder
**/
@:eager typedef Encoder = _internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder;
/**
    * A DecodingError is something the spec defines as a decoding error.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/http2/hpack/#DecodingError
**/
@:eager typedef DecodingError = _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror.DecodingError;
/**
    * A HeaderField is a name-value pair. Both the name and value are
    * treated as opaque sequences of octets.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/http2/hpack/#HeaderField
**/
@:eager typedef HeaderField = _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField;
/**
    * A Decoder is the decoding context for incremental processing of
    * header blocks.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/http2/hpack/#Decoder
**/
@:eager typedef Decoder = _internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder;
/**
    * An InvalidIndexError is returned when an encoder references a table
    * entry before the static table or after the end of the dynamic table.
    * @see https://pkg.go.dev/angdotorg/x/net/http2/hpack/#InvalidIndexError
**/
@:eager typedef InvalidIndexError = _internal.golangdotorg.x.net.http2.hpack.Hpack_invalidindexerror.InvalidIndexError;
@:eager typedef Encoder_asInterface = _internal.golangdotorg.x.net.http2.hpack.Hpack_encoder_asinterface.Encoder_asInterface;
@:eager typedef EncoderPointer = _internal.golangdotorg.x.net.http2.hpack.Hpack_encoderpointer.EncoderPointer;
@:eager typedef DecodingError_asInterface = _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerror_asinterface.DecodingError_asInterface;
@:eager typedef DecodingErrorPointer = _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerrorpointer.DecodingErrorPointer;
@:eager typedef HeaderField_asInterface = _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield_asinterface.HeaderField_asInterface;
@:eager typedef HeaderFieldPointer = _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfieldpointer.HeaderFieldPointer;
@:eager typedef Decoder_asInterface = _internal.golangdotorg.x.net.http2.hpack.Hpack_decoder_asinterface.Decoder_asInterface;
@:eager typedef DecoderPointer = _internal.golangdotorg.x.net.http2.hpack.Hpack_decoderpointer.DecoderPointer;
@:eager typedef InvalidIndexError_asInterface = _internal.golangdotorg.x.net.http2.hpack.Hpack_invalidindexerror_asinterface.InvalidIndexError_asInterface;
@:eager typedef InvalidIndexErrorPointer = _internal.golangdotorg.x.net.http2.hpack.Hpack_invalidindexerrorpointer.InvalidIndexErrorPointer;
@:eager typedef EncoderPointer_asInterface = _internal.golangdotorg.x.net.http2.hpack.Hpack_encoderpointer_asinterface.EncoderPointer_asInterface;
@:eager typedef EncoderPointerPointer = _internal.golangdotorg.x.net.http2.hpack.Hpack_encoderpointerpointer.EncoderPointerPointer;
@:eager typedef DecodingErrorPointer_asInterface = _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerrorpointer_asinterface.DecodingErrorPointer_asInterface;
@:eager typedef DecodingErrorPointerPointer = _internal.golangdotorg.x.net.http2.hpack.Hpack_decodingerrorpointerpointer.DecodingErrorPointerPointer;
@:eager typedef HeaderFieldPointer_asInterface = _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfieldpointer_asinterface.HeaderFieldPointer_asInterface;
@:eager typedef HeaderFieldPointerPointer = _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfieldpointerpointer.HeaderFieldPointerPointer;
@:eager typedef DecoderPointer_asInterface = _internal.golangdotorg.x.net.http2.hpack.Hpack_decoderpointer_asinterface.DecoderPointer_asInterface;
@:eager typedef DecoderPointerPointer = _internal.golangdotorg.x.net.http2.hpack.Hpack_decoderpointerpointer.DecoderPointerPointer;
@:eager typedef InvalidIndexErrorPointer_asInterface = _internal.golangdotorg.x.net.http2.hpack.Hpack_invalidindexerrorpointer_asinterface.InvalidIndexErrorPointer_asInterface;
@:eager typedef InvalidIndexErrorPointerPointer = _internal.golangdotorg.x.net.http2.hpack.Hpack_invalidindexerrorpointerpointer.InvalidIndexErrorPointerPointer;
/**
    * Package hpack implements HPACK, a compression format for
    * efficiently representing HTTP header fields in the context of HTTP/2.
    * 
    * See http://tools.ietf.org/html/draft-ietf-httpbis-header-compression-09
**/
class Hpack {
    /**
        * NewEncoder returns a new Encoder which performs HPACK encoding. An
        * encoded data is written to w.
        * @see https://pkg.go.dev/angdotorg/x/net/http2/hpack/#NewEncoder
    **/
    static public inline function newEncoder(_w:go._internal.io.Io_writer.Writer):go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder> return _internal.golangdotorg.x.net.http2.hpack.Hpack_newencoder.newEncoder(_w);
    /**
        * NewDecoder returns a new decoder with the provided maximum dynamic
        * table size. The emitFunc will be called for each valid field
        * parsed, in the same goroutine as calls to Write, before Write returns.
        * @see https://pkg.go.dev/angdotorg/x/net/http2/hpack/#NewDecoder
    **/
    static public inline function newDecoder(_maxDynamicTableSize:go.GoUInt32, _emitFunc:HeaderField -> Void):go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> return _internal.golangdotorg.x.net.http2.hpack.Hpack_newdecoder.newDecoder(_maxDynamicTableSize, _emitFunc);
    /**
        * HuffmanDecode decodes the string in v and writes the expanded
        * result to w, returning the number of bytes written to w and the
        * Write call's return value. At most one Write call is made.
        * @see https://pkg.go.dev/angdotorg/x/net/http2/hpack/#HuffmanDecode
    **/
    static public inline function huffmanDecode(_w:go._internal.io.Io_writer.Writer, _v:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return _internal.golangdotorg.x.net.http2.hpack.Hpack_huffmandecode.huffmanDecode(_w, _v);
    /**
        * HuffmanDecodeToString decodes the string in v.
        * @see https://pkg.go.dev/angdotorg/x/net/http2/hpack/#HuffmanDecodeToString
    **/
    static public inline function huffmanDecodeToString(_v:go.Slice<go.GoUInt8>):{ var _0 : go.GoString; var _1 : go.Error; } return _internal.golangdotorg.x.net.http2.hpack.Hpack_huffmandecodetostring.huffmanDecodeToString(_v);
    /**
        * AppendHuffmanString appends s, as encoded in Huffman codes, to dst
        * and returns the extended buffer.
        * @see https://pkg.go.dev/angdotorg/x/net/http2/hpack/#AppendHuffmanString
    **/
    static public inline function appendHuffmanString(_dst:go.Slice<go.GoUInt8>, _s:go.GoString):go.Slice<go.GoUInt8> return _internal.golangdotorg.x.net.http2.hpack.Hpack_appendhuffmanstring.appendHuffmanString(_dst, _s);
    /**
        * HuffmanEncodeLength returns the number of bytes required to encode
        * s in Huffman codes. The result is round up to byte boundary.
        * @see https://pkg.go.dev/angdotorg/x/net/http2/hpack/#HuffmanEncodeLength
    **/
    static public inline function huffmanEncodeLength(_s:go.GoString):go.GoUInt64 return _internal.golangdotorg.x.net.http2.hpack.Hpack_huffmanencodelength.huffmanEncodeLength(_s);
}
