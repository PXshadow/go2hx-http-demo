package go.bytes;
/**
    * MinRead is the minimum slice size passed to a Read call by
    * Buffer.ReadFrom. As long as the Buffer has at least MinRead bytes beyond
    * what is required to hold the contents of r, ReadFrom will not grow the
    * underlying buffer.
    
    
**/
var minRead : go.GoUInt64 = 512i64;
/**
    * ErrTooLarge is passed to panic if memory cannot be allocated to store data in a buffer.
    
    
**/
var errTooLarge(get, set) : go.Error;
private function get_errTooLarge():go.Error return go._internal.bytes.Bytes_errtoolarge.errTooLarge;
private function set_errTooLarge(v:go.Error):go.Error {
    go._internal.bytes.Bytes_errtoolarge.errTooLarge = v;
    return v;
}
/**
    * A Buffer is a variable-sized buffer of bytes with Read and Write methods.
    * The zero value for Buffer is an empty buffer ready to use.
    
    
    * @see https://pkg.go.dev/bytes/#Buffer
**/
@:eager typedef Buffer = go._internal.bytes.Bytes_buffer.Buffer;
/**
    * A Reader implements the io.Reader, io.ReaderAt, io.WriterTo, io.Seeker,
    * io.ByteScanner, and io.RuneScanner interfaces by reading from
    * a byte slice.
    * Unlike a Buffer, a Reader is read-only and supports seeking.
    * The zero value for Reader operates like a Reader of an empty slice.
    
    
    * @see https://pkg.go.dev/bytes/#Reader
**/
@:eager typedef Reader = go._internal.bytes.Bytes_reader.Reader;
@:eager typedef Buffer_asInterface = go._internal.bytes.Bytes_buffer_asinterface.Buffer_asInterface;
@:eager typedef BufferPointer = go._internal.bytes.Bytes_bufferpointer.BufferPointer;
@:eager typedef Reader_asInterface = go._internal.bytes.Bytes_reader_asinterface.Reader_asInterface;
@:eager typedef ReaderPointer = go._internal.bytes.Bytes_readerpointer.ReaderPointer;
@:eager typedef BufferPointer_asInterface = go._internal.bytes.Bytes_bufferpointer_asinterface.BufferPointer_asInterface;
@:eager typedef BufferPointerPointer = go._internal.bytes.Bytes_bufferpointerpointer.BufferPointerPointer;
@:eager typedef ReaderPointer_asInterface = go._internal.bytes.Bytes_readerpointer_asinterface.ReaderPointer_asInterface;
@:eager typedef ReaderPointerPointer = go._internal.bytes.Bytes_readerpointerpointer.ReaderPointerPointer;
/**
    * Package bytes implements functions for the manipulation of byte slices.
    * It is analogous to the facilities of the [strings] package.
**/
class Bytes {
    /**
        * NewBuffer creates and initializes a new Buffer using buf as its
        * initial contents. The new Buffer takes ownership of buf, and the
        * caller should not use buf after this call. NewBuffer is intended to
        * prepare a Buffer to read existing data. It can also be used to set
        * the initial size of the internal buffer for writing. To do that,
        * buf should have the desired capacity but a length of zero.
        * 
        * In most cases, new(Buffer) (or just declaring a Buffer variable) is
        * sufficient to initialize a Buffer.
        * @see https://pkg.go.dev/bytes/#NewBuffer
    **/
    static public inline function newBuffer(_buf:go.Slice<go.GoUInt8>):go.Ref<go._internal.bytes.Bytes_buffer.Buffer> return go._internal.bytes.Bytes_newbuffer.newBuffer(_buf);
    /**
        * NewBufferString creates and initializes a new Buffer using string s as its
        * initial contents. It is intended to prepare a buffer to read an existing
        * string.
        * 
        * In most cases, new(Buffer) (or just declaring a Buffer variable) is
        * sufficient to initialize a Buffer.
        * @see https://pkg.go.dev/bytes/#NewBufferString
    **/
    static public inline function newBufferString(_s:go.GoString):go.Ref<go._internal.bytes.Bytes_buffer.Buffer> return go._internal.bytes.Bytes_newbufferstring.newBufferString(_s);
    /**
        * Equal reports whether a and b
        * are the same length and contain the same bytes.
        * A nil argument is equivalent to an empty slice.
        * @see https://pkg.go.dev/bytes/#Equal
    **/
    static public inline function equal(_a:go.Slice<go.GoUInt8>, _b:go.Slice<go.GoUInt8>):Bool return go._internal.bytes.Bytes_equal.equal(_a, _b);
    /**
        * Compare returns an integer comparing two byte slices lexicographically.
        * The result will be 0 if a == b, -1 if a < b, and +1 if a > b.
        * A nil argument is equivalent to an empty slice.
        * @see https://pkg.go.dev/bytes/#Compare
    **/
    static public inline function compare(_a:go.Slice<go.GoUInt8>, _b:go.Slice<go.GoUInt8>):go.GoInt return go._internal.bytes.Bytes_compare.compare(_a, _b);
    /**
        * Count counts the number of non-overlapping instances of sep in s.
        * If sep is an empty slice, Count returns 1 + the number of UTF-8-encoded code points in s.
        * @see https://pkg.go.dev/bytes/#Count
    **/
    static public inline function count(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):go.GoInt return go._internal.bytes.Bytes_count.count(_s, _sep);
    /**
        * Contains reports whether subslice is within b.
        * @see https://pkg.go.dev/bytes/#Contains
    **/
    static public inline function contains(_b:go.Slice<go.GoUInt8>, _subslice:go.Slice<go.GoUInt8>):Bool return go._internal.bytes.Bytes_contains.contains(_b, _subslice);
    /**
        * ContainsAny reports whether any of the UTF-8-encoded code points in chars are within b.
        * @see https://pkg.go.dev/bytes/#ContainsAny
    **/
    static public inline function containsAny(_b:go.Slice<go.GoUInt8>, _chars:go.GoString):Bool return go._internal.bytes.Bytes_containsany.containsAny(_b, _chars);
    /**
        * ContainsRune reports whether the rune is contained in the UTF-8-encoded byte slice b.
        * @see https://pkg.go.dev/bytes/#ContainsRune
    **/
    static public inline function containsRune(_b:go.Slice<go.GoUInt8>, _r:go.GoInt32):Bool return go._internal.bytes.Bytes_containsrune.containsRune(_b, _r);
    /**
        * ContainsFunc reports whether any of the UTF-8-encoded code points r within b satisfy f(r).
        * @see https://pkg.go.dev/bytes/#ContainsFunc
    **/
    static public inline function containsFunc(_b:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool):Bool return go._internal.bytes.Bytes_containsfunc.containsFunc(_b, _f);
    /**
        * IndexByte returns the index of the first instance of c in b, or -1 if c is not present in b.
        * @see https://pkg.go.dev/bytes/#IndexByte
    **/
    static public inline function indexByte(_b:go.Slice<go.GoUInt8>, _c:go.GoUInt8):go.GoInt return go._internal.bytes.Bytes_indexbyte.indexByte(_b, _c);
    /**
        * LastIndex returns the index of the last instance of sep in s, or -1 if sep is not present in s.
        * @see https://pkg.go.dev/bytes/#LastIndex
    **/
    static public inline function lastIndex(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):go.GoInt return go._internal.bytes.Bytes_lastindex.lastIndex(_s, _sep);
    /**
        * LastIndexByte returns the index of the last instance of c in s, or -1 if c is not present in s.
        * @see https://pkg.go.dev/bytes/#LastIndexByte
    **/
    static public inline function lastIndexByte(_s:go.Slice<go.GoUInt8>, _c:go.GoUInt8):go.GoInt return go._internal.bytes.Bytes_lastindexbyte.lastIndexByte(_s, _c);
    /**
        * IndexRune interprets s as a sequence of UTF-8-encoded code points.
        * It returns the byte index of the first occurrence in s of the given rune.
        * It returns -1 if rune is not present in s.
        * If r is utf8.RuneError, it returns the first instance of any
        * invalid UTF-8 byte sequence.
        * @see https://pkg.go.dev/bytes/#IndexRune
    **/
    static public inline function indexRune(_s:go.Slice<go.GoUInt8>, _r:go.GoInt32):go.GoInt return go._internal.bytes.Bytes_indexrune.indexRune(_s, _r);
    /**
        * IndexAny interprets s as a sequence of UTF-8-encoded Unicode code points.
        * It returns the byte index of the first occurrence in s of any of the Unicode
        * code points in chars. It returns -1 if chars is empty or if there is no code
        * point in common.
        * @see https://pkg.go.dev/bytes/#IndexAny
    **/
    static public inline function indexAny(_s:go.Slice<go.GoUInt8>, _chars:go.GoString):go.GoInt return go._internal.bytes.Bytes_indexany.indexAny(_s, _chars);
    /**
        * LastIndexAny interprets s as a sequence of UTF-8-encoded Unicode code
        * points. It returns the byte index of the last occurrence in s of any of
        * the Unicode code points in chars. It returns -1 if chars is empty or if
        * there is no code point in common.
        * @see https://pkg.go.dev/bytes/#LastIndexAny
    **/
    static public inline function lastIndexAny(_s:go.Slice<go.GoUInt8>, _chars:go.GoString):go.GoInt return go._internal.bytes.Bytes_lastindexany.lastIndexAny(_s, _chars);
    /**
        * SplitN slices s into subslices separated by sep and returns a slice of
        * the subslices between those separators.
        * If sep is empty, SplitN splits after each UTF-8 sequence.
        * The count determines the number of subslices to return:
        * 
        * 	n > 0: at most n subslices; the last subslice will be the unsplit remainder.
        * 	n == 0: the result is nil (zero subslices)
        * 	n < 0: all subslices
        * 
        * To split around the first instance of a separator, see Cut.
        * @see https://pkg.go.dev/bytes/#SplitN
    **/
    static public inline function splitN(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>, _n:go.GoInt):go.Slice<go.Slice<go.GoUInt8>> return go._internal.bytes.Bytes_splitn.splitN(_s, _sep, _n);
    /**
        * SplitAfterN slices s into subslices after each instance of sep and
        * returns a slice of those subslices.
        * If sep is empty, SplitAfterN splits after each UTF-8 sequence.
        * The count determines the number of subslices to return:
        * 
        * 	n > 0: at most n subslices; the last subslice will be the unsplit remainder.
        * 	n == 0: the result is nil (zero subslices)
        * 	n < 0: all subslices
        * @see https://pkg.go.dev/bytes/#SplitAfterN
    **/
    static public inline function splitAfterN(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>, _n:go.GoInt):go.Slice<go.Slice<go.GoUInt8>> return go._internal.bytes.Bytes_splitaftern.splitAfterN(_s, _sep, _n);
    /**
        * Split slices s into all subslices separated by sep and returns a slice of
        * the subslices between those separators.
        * If sep is empty, Split splits after each UTF-8 sequence.
        * It is equivalent to SplitN with a count of -1.
        * 
        * To split around the first instance of a separator, see Cut.
        * @see https://pkg.go.dev/bytes/#Split
    **/
    static public inline function split(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):go.Slice<go.Slice<go.GoUInt8>> return go._internal.bytes.Bytes_split.split(_s, _sep);
    /**
        * SplitAfter slices s into all subslices after each instance of sep and
        * returns a slice of those subslices.
        * If sep is empty, SplitAfter splits after each UTF-8 sequence.
        * It is equivalent to SplitAfterN with a count of -1.
        * @see https://pkg.go.dev/bytes/#SplitAfter
    **/
    static public inline function splitAfter(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):go.Slice<go.Slice<go.GoUInt8>> return go._internal.bytes.Bytes_splitafter.splitAfter(_s, _sep);
    /**
        * Fields interprets s as a sequence of UTF-8-encoded code points.
        * It splits the slice s around each instance of one or more consecutive white space
        * characters, as defined by unicode.IsSpace, returning a slice of subslices of s or an
        * empty slice if s contains only white space.
        * @see https://pkg.go.dev/bytes/#Fields
    **/
    static public inline function fields(_s:go.Slice<go.GoUInt8>):go.Slice<go.Slice<go.GoUInt8>> return go._internal.bytes.Bytes_fields.fields(_s);
    /**
        * FieldsFunc interprets s as a sequence of UTF-8-encoded code points.
        * It splits the slice s at each run of code points c satisfying f(c) and
        * returns a slice of subslices of s. If all code points in s satisfy f(c), or
        * len(s) == 0, an empty slice is returned.
        * 
        * FieldsFunc makes no guarantees about the order in which it calls f(c)
        * and assumes that f always returns the same value for a given c.
        * @see https://pkg.go.dev/bytes/#FieldsFunc
    **/
    static public inline function fieldsFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool):go.Slice<go.Slice<go.GoUInt8>> return go._internal.bytes.Bytes_fieldsfunc.fieldsFunc(_s, _f);
    /**
        * Join concatenates the elements of s to create a new byte slice. The separator
        * sep is placed between elements in the resulting slice.
        * @see https://pkg.go.dev/bytes/#Join
    **/
    static public inline function join(_s:go.Slice<go.Slice<go.GoUInt8>>, _sep:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_join.join(_s, _sep);
    /**
        * HasPrefix tests whether the byte slice s begins with prefix.
        * @see https://pkg.go.dev/bytes/#HasPrefix
    **/
    static public inline function hasPrefix(_s:go.Slice<go.GoUInt8>, _prefix:go.Slice<go.GoUInt8>):Bool return go._internal.bytes.Bytes_hasprefix.hasPrefix(_s, _prefix);
    /**
        * HasSuffix tests whether the byte slice s ends with suffix.
        * @see https://pkg.go.dev/bytes/#HasSuffix
    **/
    static public inline function hasSuffix(_s:go.Slice<go.GoUInt8>, _suffix:go.Slice<go.GoUInt8>):Bool return go._internal.bytes.Bytes_hassuffix.hasSuffix(_s, _suffix);
    /**
        * Map returns a copy of the byte slice s with all its characters modified
        * according to the mapping function. If mapping returns a negative value, the character is
        * dropped from the byte slice with no replacement. The characters in s and the
        * output are interpreted as UTF-8-encoded code points.
        * @see https://pkg.go.dev/bytes/#Map_
    **/
    static public inline function map_(_mapping:go.GoInt32 -> go.GoInt32, _s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_map_.map_(_mapping, _s);
    /**
        * Repeat returns a new byte slice consisting of count copies of b.
        * 
        * It panics if count is negative or if the result of (len(b) * count)
        * overflows.
        * @see https://pkg.go.dev/bytes/#Repeat
    **/
    static public inline function repeat(_b:go.Slice<go.GoUInt8>, _count:go.GoInt):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_repeat.repeat(_b, _count);
    /**
        * ToUpper returns a copy of the byte slice s with all Unicode letters mapped to
        * their upper case.
        * @see https://pkg.go.dev/bytes/#ToUpper
    **/
    static public inline function toUpper(_s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_toupper.toUpper(_s);
    /**
        * ToLower returns a copy of the byte slice s with all Unicode letters mapped to
        * their lower case.
        * @see https://pkg.go.dev/bytes/#ToLower
    **/
    static public inline function toLower(_s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_tolower.toLower(_s);
    /**
        * ToTitle treats s as UTF-8-encoded bytes and returns a copy with all the Unicode letters mapped to their title case.
        * @see https://pkg.go.dev/bytes/#ToTitle
    **/
    static public inline function toTitle(_s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_totitle.toTitle(_s);
    /**
        * ToUpperSpecial treats s as UTF-8-encoded bytes and returns a copy with all the Unicode letters mapped to their
        * upper case, giving priority to the special casing rules.
        * @see https://pkg.go.dev/bytes/#ToUpperSpecial
    **/
    static public inline function toUpperSpecial(_c:go._internal.unicode.Unicode_specialcase.SpecialCase, _s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_toupperspecial.toUpperSpecial(_c, _s);
    /**
        * ToLowerSpecial treats s as UTF-8-encoded bytes and returns a copy with all the Unicode letters mapped to their
        * lower case, giving priority to the special casing rules.
        * @see https://pkg.go.dev/bytes/#ToLowerSpecial
    **/
    static public inline function toLowerSpecial(_c:go._internal.unicode.Unicode_specialcase.SpecialCase, _s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_tolowerspecial.toLowerSpecial(_c, _s);
    /**
        * ToTitleSpecial treats s as UTF-8-encoded bytes and returns a copy with all the Unicode letters mapped to their
        * title case, giving priority to the special casing rules.
        * @see https://pkg.go.dev/bytes/#ToTitleSpecial
    **/
    static public inline function toTitleSpecial(_c:go._internal.unicode.Unicode_specialcase.SpecialCase, _s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_totitlespecial.toTitleSpecial(_c, _s);
    /**
        * ToValidUTF8 treats s as UTF-8-encoded bytes and returns a copy with each run of bytes
        * representing invalid UTF-8 replaced with the bytes in replacement, which may be empty.
        * @see https://pkg.go.dev/bytes/#ToValidUTF8
    **/
    static public inline function toValidUTF8(_s:go.Slice<go.GoUInt8>, _replacement:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_tovalidutf8.toValidUTF8(_s, _replacement);
    /**
        * Title treats s as UTF-8-encoded bytes and returns a copy with all Unicode letters that begin
        * words mapped to their title case.
        * 
        * Deprecated: The rule Title uses for word boundaries does not handle Unicode
        * punctuation properly. Use golang.org/x/text/cases instead.
        * @see https://pkg.go.dev/bytes/#Title
    **/
    static public inline function title(_s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_title.title(_s);
    /**
        * TrimLeftFunc treats s as UTF-8-encoded bytes and returns a subslice of s by slicing off
        * all leading UTF-8-encoded code points c that satisfy f(c).
        * @see https://pkg.go.dev/bytes/#TrimLeftFunc
    **/
    static public inline function trimLeftFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_trimleftfunc.trimLeftFunc(_s, _f);
    /**
        * TrimRightFunc returns a subslice of s by slicing off all trailing
        * UTF-8-encoded code points c that satisfy f(c).
        * @see https://pkg.go.dev/bytes/#TrimRightFunc
    **/
    static public inline function trimRightFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_trimrightfunc.trimRightFunc(_s, _f);
    /**
        * TrimFunc returns a subslice of s by slicing off all leading and trailing
        * UTF-8-encoded code points c that satisfy f(c).
        * @see https://pkg.go.dev/bytes/#TrimFunc
    **/
    static public inline function trimFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_trimfunc.trimFunc(_s, _f);
    /**
        * TrimPrefix returns s without the provided leading prefix string.
        * If s doesn't start with prefix, s is returned unchanged.
        * @see https://pkg.go.dev/bytes/#TrimPrefix
    **/
    static public inline function trimPrefix(_s:go.Slice<go.GoUInt8>, _prefix:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_trimprefix.trimPrefix(_s, _prefix);
    /**
        * TrimSuffix returns s without the provided trailing suffix string.
        * If s doesn't end with suffix, s is returned unchanged.
        * @see https://pkg.go.dev/bytes/#TrimSuffix
    **/
    static public inline function trimSuffix(_s:go.Slice<go.GoUInt8>, _suffix:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_trimsuffix.trimSuffix(_s, _suffix);
    /**
        * IndexFunc interprets s as a sequence of UTF-8-encoded code points.
        * It returns the byte index in s of the first Unicode
        * code point satisfying f(c), or -1 if none do.
        * @see https://pkg.go.dev/bytes/#IndexFunc
    **/
    static public inline function indexFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool):go.GoInt return go._internal.bytes.Bytes_indexfunc.indexFunc(_s, _f);
    /**
        * LastIndexFunc interprets s as a sequence of UTF-8-encoded code points.
        * It returns the byte index in s of the last Unicode
        * code point satisfying f(c), or -1 if none do.
        * @see https://pkg.go.dev/bytes/#LastIndexFunc
    **/
    static public inline function lastIndexFunc(_s:go.Slice<go.GoUInt8>, _f:go.GoInt32 -> Bool):go.GoInt return go._internal.bytes.Bytes_lastindexfunc.lastIndexFunc(_s, _f);
    /**
        * Trim returns a subslice of s by slicing off all leading and
        * trailing UTF-8-encoded code points contained in cutset.
        * @see https://pkg.go.dev/bytes/#Trim
    **/
    static public inline function trim(_s:go.Slice<go.GoUInt8>, _cutset:go.GoString):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_trim.trim(_s, _cutset);
    /**
        * TrimLeft returns a subslice of s by slicing off all leading
        * UTF-8-encoded code points contained in cutset.
        * @see https://pkg.go.dev/bytes/#TrimLeft
    **/
    static public inline function trimLeft(_s:go.Slice<go.GoUInt8>, _cutset:go.GoString):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_trimleft.trimLeft(_s, _cutset);
    /**
        * TrimRight returns a subslice of s by slicing off all trailing
        * UTF-8-encoded code points that are contained in cutset.
        * @see https://pkg.go.dev/bytes/#TrimRight
    **/
    static public inline function trimRight(_s:go.Slice<go.GoUInt8>, _cutset:go.GoString):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_trimright.trimRight(_s, _cutset);
    /**
        * TrimSpace returns a subslice of s by slicing off all leading and
        * trailing white space, as defined by Unicode.
        * @see https://pkg.go.dev/bytes/#TrimSpace
    **/
    static public inline function trimSpace(_s:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_trimspace.trimSpace(_s);
    /**
        * Runes interprets s as a sequence of UTF-8-encoded code points.
        * It returns a slice of runes (Unicode code points) equivalent to s.
        * @see https://pkg.go.dev/bytes/#Runes
    **/
    static public inline function runes(_s:go.Slice<go.GoUInt8>):go.Slice<go.GoInt32> return go._internal.bytes.Bytes_runes.runes(_s);
    /**
        * Replace returns a copy of the slice s with the first n
        * non-overlapping instances of old replaced by new.
        * If old is empty, it matches at the beginning of the slice
        * and after each UTF-8 sequence, yielding up to k+1 replacements
        * for a k-rune slice.
        * If n < 0, there is no limit on the number of replacements.
        * @see https://pkg.go.dev/bytes/#Replace
    **/
    static public inline function replace(_s:go.Slice<go.GoUInt8>, _old:go.Slice<go.GoUInt8>, _new_:go.Slice<go.GoUInt8>, _n:go.GoInt):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_replace.replace(_s, _old, _new_, _n);
    /**
        * ReplaceAll returns a copy of the slice s with all
        * non-overlapping instances of old replaced by new.
        * If old is empty, it matches at the beginning of the slice
        * and after each UTF-8 sequence, yielding up to k+1 replacements
        * for a k-rune slice.
        * @see https://pkg.go.dev/bytes/#ReplaceAll
    **/
    static public inline function replaceAll(_s:go.Slice<go.GoUInt8>, _old:go.Slice<go.GoUInt8>, _new_:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_replaceall.replaceAll(_s, _old, _new_);
    /**
        * EqualFold reports whether s and t, interpreted as UTF-8 strings,
        * are equal under simple Unicode case-folding, which is a more general
        * form of case-insensitivity.
        * @see https://pkg.go.dev/bytes/#EqualFold
    **/
    static public inline function equalFold(_s:go.Slice<go.GoUInt8>, _t:go.Slice<go.GoUInt8>):Bool return go._internal.bytes.Bytes_equalfold.equalFold(_s, _t);
    /**
        * Index returns the index of the first instance of sep in s, or -1 if sep is not present in s.
        * @see https://pkg.go.dev/bytes/#Index
    **/
    static public inline function index(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):go.GoInt return go._internal.bytes.Bytes_index.index(_s, _sep);
    /**
        * Cut slices s around the first instance of sep,
        * returning the text before and after sep.
        * The found result reports whether sep appears in s.
        * If sep does not appear in s, cut returns s, nil, false.
        * 
        * Cut returns slices of the original slice s, not copies.
        * @see https://pkg.go.dev/bytes/#Cut
    **/
    static public inline function cut(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Slice<go.GoUInt8>; var _2 : Bool; } return go._internal.bytes.Bytes_cut.cut(_s, _sep);
    /**
        * Clone returns a copy of b[:len(b)].
        * The result may have additional unused capacity.
        * Clone(nil) returns nil.
        * @see https://pkg.go.dev/bytes/#Clone
    **/
    static public inline function clone(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.bytes.Bytes_clone.clone(_b);
    /**
        * CutPrefix returns s without the provided leading prefix byte slice
        * and reports whether it found the prefix.
        * If s doesn't start with prefix, CutPrefix returns s, false.
        * If prefix is the empty byte slice, CutPrefix returns s, true.
        * 
        * CutPrefix returns slices of the original slice s, not copies.
        * @see https://pkg.go.dev/bytes/#CutPrefix
    **/
    static public inline function cutPrefix(_s:go.Slice<go.GoUInt8>, _prefix:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; } return go._internal.bytes.Bytes_cutprefix.cutPrefix(_s, _prefix);
    /**
        * CutSuffix returns s without the provided ending suffix byte slice
        * and reports whether it found the suffix.
        * If s doesn't end with suffix, CutSuffix returns s, false.
        * If suffix is the empty byte slice, CutSuffix returns s, true.
        * 
        * CutSuffix returns slices of the original slice s, not copies.
        * @see https://pkg.go.dev/bytes/#CutSuffix
    **/
    static public inline function cutSuffix(_s:go.Slice<go.GoUInt8>, _suffix:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; } return go._internal.bytes.Bytes_cutsuffix.cutSuffix(_s, _suffix);
    /**
        * NewReader returns a new Reader reading from b.
        * @see https://pkg.go.dev/bytes/#NewReader
    **/
    static public inline function newReader(_b:go.Slice<go.GoUInt8>):go.Ref<go._internal.bytes.Bytes_reader.Reader> return go._internal.bytes.Bytes_newreader.newReader(_b);
}
