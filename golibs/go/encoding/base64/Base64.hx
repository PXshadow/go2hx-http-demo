package go.encoding.base64;
/**
    
    
    * Standard padding character
**/
var stdPadding : go.GoInt32 = 61i64;
/**
    
    
    * No padding
**/
var noPadding : go.GoInt32 = -1i64;
/**
    * StdEncoding is the standard base64 encoding, as defined in
    * RFC 4648.
    
    
**/
var stdEncoding(get, set) : go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>;
private function get_stdEncoding():go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> return go._internal.encoding.base64.Base64_stdencoding.stdEncoding;
private function set_stdEncoding(v:go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>):go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> {
    go._internal.encoding.base64.Base64_stdencoding.stdEncoding = v;
    return v;
}
/**
    * URLEncoding is the alternate base64 encoding defined in RFC 4648.
    * It is typically used in URLs and file names.
    
    
**/
var uRLEncoding(get, set) : go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>;
private function get_uRLEncoding():go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> return go._internal.encoding.base64.Base64_urlencoding.uRLEncoding;
private function set_uRLEncoding(v:go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>):go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> {
    go._internal.encoding.base64.Base64_urlencoding.uRLEncoding = v;
    return v;
}
/**
    * RawStdEncoding is the standard raw, unpadded base64 encoding,
    * as defined in RFC 4648 section 3.2.
    * This is the same as StdEncoding but omits padding characters.
    
    
**/
var rawStdEncoding(get, set) : go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>;
private function get_rawStdEncoding():go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> return go._internal.encoding.base64.Base64_rawstdencoding.rawStdEncoding;
private function set_rawStdEncoding(v:go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>):go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> {
    go._internal.encoding.base64.Base64_rawstdencoding.rawStdEncoding = v;
    return v;
}
/**
    * RawURLEncoding is the unpadded alternate base64 encoding defined in RFC 4648.
    * It is typically used in URLs and file names.
    * This is the same as URLEncoding but omits padding characters.
    
    
**/
var rawURLEncoding(get, set) : go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>;
private function get_rawURLEncoding():go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> return go._internal.encoding.base64.Base64_rawurlencoding.rawURLEncoding;
private function set_rawURLEncoding(v:go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>):go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> {
    go._internal.encoding.base64.Base64_rawurlencoding.rawURLEncoding = v;
    return v;
}
/**
    * An Encoding is a radix 64 encoding/decoding scheme, defined by a
    * 64-character alphabet. The most common encoding is the "base64"
    * encoding defined in RFC 4648 and used in MIME (RFC 2045) and PEM
    * (RFC 1421).  RFC 4648 also defines an alternate encoding, which is
    * the standard encoding with - and _ substituted for + and /.
    
    
    * @see https://pkg.go.dev/encoding/base64/#Encoding
**/
@:eager typedef Encoding = go._internal.encoding.base64.Base64_encoding.Encoding;
/**
    
    * @see https://pkg.go.dev/encoding/base64/#CorruptInputError
**/
@:eager typedef CorruptInputError = go._internal.encoding.base64.Base64_corruptinputerror.CorruptInputError;
@:eager typedef Encoding_asInterface = go._internal.encoding.base64.Base64_encoding_asinterface.Encoding_asInterface;
@:eager typedef EncodingPointer = go._internal.encoding.base64.Base64_encodingpointer.EncodingPointer;
@:eager typedef CorruptInputError_asInterface = go._internal.encoding.base64.Base64_corruptinputerror_asinterface.CorruptInputError_asInterface;
@:eager typedef CorruptInputErrorPointer = go._internal.encoding.base64.Base64_corruptinputerrorpointer.CorruptInputErrorPointer;
@:eager typedef EncodingPointer_asInterface = go._internal.encoding.base64.Base64_encodingpointer_asinterface.EncodingPointer_asInterface;
@:eager typedef EncodingPointerPointer = go._internal.encoding.base64.Base64_encodingpointerpointer.EncodingPointerPointer;
@:eager typedef CorruptInputErrorPointer_asInterface = go._internal.encoding.base64.Base64_corruptinputerrorpointer_asinterface.CorruptInputErrorPointer_asInterface;
@:eager typedef CorruptInputErrorPointerPointer = go._internal.encoding.base64.Base64_corruptinputerrorpointerpointer.CorruptInputErrorPointerPointer;
/**
    * Package base64 implements base64 encoding as specified by RFC 4648.
**/
class Base64 {
    /**
        * NewEncoding returns a new padded Encoding defined by the given alphabet,
        * which must be a 64-byte string that does not contain the padding character
        * or CR / LF ('\r', '\n'). The alphabet is treated as sequence of byte values
        * without any special treatment for multi-byte UTF-8.
        * The resulting Encoding uses the default padding character ('='),
        * which may be changed or disabled via WithPadding.
        * @see https://pkg.go.dev/encoding/base64/#NewEncoding
    **/
    static public inline function newEncoding(_encoder:go.GoString):go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> return go._internal.encoding.base64.Base64_newencoding.newEncoding(_encoder);
    /**
        * NewEncoder returns a new base64 stream encoder. Data written to
        * the returned writer will be encoded using enc and then written to w.
        * Base64 encodings operate in 4-byte blocks; when finished
        * writing, the caller must Close the returned encoder to flush any
        * partially written blocks.
        * @see https://pkg.go.dev/encoding/base64/#NewEncoder
    **/
    static public inline function newEncoder(_enc:go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>, _w:go._internal.io.Io_writer.Writer):go._internal.io.Io_writecloser.WriteCloser return go._internal.encoding.base64.Base64_newencoder.newEncoder(_enc, _w);
    /**
        * NewDecoder constructs a new base64 stream decoder.
        * @see https://pkg.go.dev/encoding/base64/#NewDecoder
    **/
    static public inline function newDecoder(_enc:go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding>, _r:go._internal.io.Io_reader.Reader):go._internal.io.Io_reader.Reader return go._internal.encoding.base64.Base64_newdecoder.newDecoder(_enc, _r);
}
