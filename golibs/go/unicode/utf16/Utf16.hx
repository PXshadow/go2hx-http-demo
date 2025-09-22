package go.unicode.utf16;
/**
    * Package utf16 implements encoding and decoding of UTF-16 sequences.
**/
class Utf16 {
    /**
        * IsSurrogate reports whether the specified Unicode code point
        * can appear in a surrogate pair.
        * @see https://pkg.go.dev/unicode/utf16/#IsSurrogate
    **/
    static public inline function isSurrogate(_r:go.GoInt32):Bool return go._internal.unicode.utf16.Utf16_issurrogate.isSurrogate(_r);
    /**
        * DecodeRune returns the UTF-16 decoding of a surrogate pair.
        * If the pair is not a valid UTF-16 surrogate pair, DecodeRune returns
        * the Unicode replacement code point U+FFFD.
        * @see https://pkg.go.dev/unicode/utf16/#DecodeRune
    **/
    static public inline function decodeRune(_r1:go.GoInt32, _r2:go.GoInt32):go.GoInt32 return go._internal.unicode.utf16.Utf16_decoderune.decodeRune(_r1, _r2);
    /**
        * EncodeRune returns the UTF-16 surrogate pair r1, r2 for the given rune.
        * If the rune is not a valid Unicode code point or does not need encoding,
        * EncodeRune returns U+FFFD, U+FFFD.
        * @see https://pkg.go.dev/unicode/utf16/#EncodeRune
    **/
    static public inline function encodeRune(_r:go.GoInt32):{ var _0 : go.GoInt32; var _1 : go.GoInt32; } return go._internal.unicode.utf16.Utf16_encoderune.encodeRune(_r);
    /**
        * Encode returns the UTF-16 encoding of the Unicode code point sequence s.
        * @see https://pkg.go.dev/unicode/utf16/#Encode
    **/
    static public inline function encode(_s:go.Slice<go.GoInt32>):go.Slice<go.GoUInt16> return go._internal.unicode.utf16.Utf16_encode.encode(_s);
    /**
        * AppendRune appends the UTF-16 encoding of the Unicode code point r
        * to the end of p and returns the extended buffer. If the rune is not
        * a valid Unicode code point, it appends the encoding of U+FFFD.
        * @see https://pkg.go.dev/unicode/utf16/#AppendRune
    **/
    static public inline function appendRune(_a:go.Slice<go.GoUInt16>, _r:go.GoInt32):go.Slice<go.GoUInt16> return go._internal.unicode.utf16.Utf16_appendrune.appendRune(_a, _r);
    /**
        * Decode returns the Unicode code point sequence represented
        * by the UTF-16 encoding s.
        * @see https://pkg.go.dev/unicode/utf16/#Decode
    **/
    static public inline function decode(_s:go.Slice<go.GoUInt16>):go.Slice<go.GoInt32> return go._internal.unicode.utf16.Utf16_decode.decode(_s);
}
