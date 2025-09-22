package go.encoding.hex;
/**
    * ErrLength reports an attempt to decode an odd-length input
    * using Decode or DecodeString.
    * The stream-based Decoder returns io.ErrUnexpectedEOF instead of ErrLength.
    
    
**/
var errLength(get, set) : go.Error;
private function get_errLength():go.Error return go._internal.encoding.hex.Hex_errlength.errLength;
private function set_errLength(v:go.Error):go.Error {
    go._internal.encoding.hex.Hex_errlength.errLength = v;
    return v;
}
/**
    * InvalidByteError values describe errors resulting from an invalid byte in a hex string.
    * @see https://pkg.go.dev/encoding/hex/#InvalidByteError
**/
@:eager typedef InvalidByteError = go._internal.encoding.hex.Hex_invalidbyteerror.InvalidByteError;
@:eager typedef InvalidByteError_asInterface = go._internal.encoding.hex.Hex_invalidbyteerror_asinterface.InvalidByteError_asInterface;
@:eager typedef InvalidByteErrorPointer = go._internal.encoding.hex.Hex_invalidbyteerrorpointer.InvalidByteErrorPointer;
@:eager typedef InvalidByteErrorPointer_asInterface = go._internal.encoding.hex.Hex_invalidbyteerrorpointer_asinterface.InvalidByteErrorPointer_asInterface;
@:eager typedef InvalidByteErrorPointerPointer = go._internal.encoding.hex.Hex_invalidbyteerrorpointerpointer.InvalidByteErrorPointerPointer;
/**
    * Package hex implements hexadecimal encoding and decoding.
**/
class Hex {
    /**
        * EncodedLen returns the length of an encoding of n source bytes.
        * Specifically, it returns n * 2.
        * @see https://pkg.go.dev/encoding/hex/#EncodedLen
    **/
    static public inline function encodedLen(_n:go.GoInt):go.GoInt return go._internal.encoding.hex.Hex_encodedlen.encodedLen(_n);
    /**
        * Encode encodes src into EncodedLen(len(src))
        * bytes of dst. As a convenience, it returns the number
        * of bytes written to dst, but this value is always EncodedLen(len(src)).
        * Encode implements hexadecimal encoding.
        * @see https://pkg.go.dev/encoding/hex/#Encode
    **/
    static public inline function encode(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):go.GoInt return go._internal.encoding.hex.Hex_encode.encode(_dst, _src);
    /**
        * DecodedLen returns the length of a decoding of x source bytes.
        * Specifically, it returns x / 2.
        * @see https://pkg.go.dev/encoding/hex/#DecodedLen
    **/
    static public inline function decodedLen(_x:go.GoInt):go.GoInt return go._internal.encoding.hex.Hex_decodedlen.decodedLen(_x);
    /**
        * Decode decodes src into DecodedLen(len(src)) bytes,
        * returning the actual number of bytes written to dst.
        * 
        * Decode expects that src contains only hexadecimal
        * characters and that src has even length.
        * If the input is malformed, Decode returns the number
        * of bytes decoded before the error.
        * @see https://pkg.go.dev/encoding/hex/#Decode
    **/
    static public inline function decode(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.encoding.hex.Hex_decode.decode(_dst, _src);
    /**
        * EncodeToString returns the hexadecimal encoding of src.
        * @see https://pkg.go.dev/encoding/hex/#EncodeToString
    **/
    static public inline function encodeToString(_src:go.Slice<go.GoUInt8>):go.GoString return go._internal.encoding.hex.Hex_encodetostring.encodeToString(_src);
    /**
        * DecodeString returns the bytes represented by the hexadecimal string s.
        * 
        * DecodeString expects that src contains only hexadecimal
        * characters and that src has even length.
        * If the input is malformed, DecodeString returns
        * the bytes decoded before the error.
        * @see https://pkg.go.dev/encoding/hex/#DecodeString
    **/
    static public inline function decodeString(_s:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.encoding.hex.Hex_decodestring.decodeString(_s);
    /**
        * Dump returns a string that contains a hex dump of the given data. The format
        * of the hex dump matches the output of `hexdump -C` on the command line.
        * @see https://pkg.go.dev/encoding/hex/#Dump
    **/
    static public inline function dump(_data:go.Slice<go.GoUInt8>):go.GoString return go._internal.encoding.hex.Hex_dump.dump(_data);
    /**
        * NewEncoder returns an io.Writer that writes lowercase hexadecimal characters to w.
        * @see https://pkg.go.dev/encoding/hex/#NewEncoder
    **/
    static public inline function newEncoder(_w:go._internal.io.Io_writer.Writer):go._internal.io.Io_writer.Writer return go._internal.encoding.hex.Hex_newencoder.newEncoder(_w);
    /**
        * NewDecoder returns an io.Reader that decodes hexadecimal characters from r.
        * NewDecoder expects that r contain only an even number of hexadecimal characters.
        * @see https://pkg.go.dev/encoding/hex/#NewDecoder
    **/
    static public inline function newDecoder(_r:go._internal.io.Io_reader.Reader):go._internal.io.Io_reader.Reader return go._internal.encoding.hex.Hex_newdecoder.newDecoder(_r);
    /**
        * Dumper returns a WriteCloser that writes a hex dump of all written data to
        * w. The format of the dump matches the output of `hexdump -C` on the command
        * line.
        * @see https://pkg.go.dev/encoding/hex/#Dumper
    **/
    static public inline function dumper(_w:go._internal.io.Io_writer.Writer):go._internal.io.Io_writecloser.WriteCloser return go._internal.encoding.hex.Hex_dumper.dumper(_w);
}
