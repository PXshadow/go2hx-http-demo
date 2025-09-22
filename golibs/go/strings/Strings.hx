package go.strings;
/**
    * A Builder is used to efficiently build a string using Write methods.
    * It minimizes memory copying. The zero value is ready to use.
    * Do not copy a non-zero Builder.
    
    
    * @see https://pkg.go.dev/strings/#Builder
**/
@:eager typedef Builder = go._internal.strings.Strings_builder.Builder;
/**
    * A Reader implements the io.Reader, io.ReaderAt, io.ByteReader, io.ByteScanner,
    * io.RuneReader, io.RuneScanner, io.Seeker, and io.WriterTo interfaces by reading
    * from a string.
    * The zero value for Reader operates like a Reader of an empty string.
    
    
    * @see https://pkg.go.dev/strings/#Reader
**/
@:eager typedef Reader = go._internal.strings.Strings_reader.Reader;
/**
    * Replacer replaces a list of strings with replacements.
    * It is safe for concurrent use by multiple goroutines.
    
    
    * @see https://pkg.go.dev/strings/#Replacer
**/
@:eager typedef Replacer = go._internal.strings.Strings_replacer.Replacer;
@:eager typedef Builder_asInterface = go._internal.strings.Strings_builder_asinterface.Builder_asInterface;
@:eager typedef BuilderPointer = go._internal.strings.Strings_builderpointer.BuilderPointer;
@:eager typedef Reader_asInterface = go._internal.strings.Strings_reader_asinterface.Reader_asInterface;
@:eager typedef ReaderPointer = go._internal.strings.Strings_readerpointer.ReaderPointer;
@:eager typedef Replacer_asInterface = go._internal.strings.Strings_replacer_asinterface.Replacer_asInterface;
@:eager typedef ReplacerPointer = go._internal.strings.Strings_replacerpointer.ReplacerPointer;
@:eager typedef BuilderPointer_asInterface = go._internal.strings.Strings_builderpointer_asinterface.BuilderPointer_asInterface;
@:eager typedef BuilderPointerPointer = go._internal.strings.Strings_builderpointerpointer.BuilderPointerPointer;
@:eager typedef ReaderPointer_asInterface = go._internal.strings.Strings_readerpointer_asinterface.ReaderPointer_asInterface;
@:eager typedef ReaderPointerPointer = go._internal.strings.Strings_readerpointerpointer.ReaderPointerPointer;
@:eager typedef ReplacerPointer_asInterface = go._internal.strings.Strings_replacerpointer_asinterface.ReplacerPointer_asInterface;
@:eager typedef ReplacerPointerPointer = go._internal.strings.Strings_replacerpointerpointer.ReplacerPointerPointer;
/**
    * Package strings implements simple functions to manipulate UTF-8 encoded strings.
    * 
    * For information about UTF-8 strings in Go, see https://blog.golang.org/strings.
**/
class Strings {
    /**
        * Clone returns a fresh copy of s.
        * It guarantees to make a copy of s into a new allocation,
        * which can be important when retaining only a small substring
        * of a much larger string. Using Clone can help such programs
        * use less memory. Of course, since using Clone makes a copy,
        * overuse of Clone can make programs use more memory.
        * Clone should typically be used only rarely, and only when
        * profiling indicates that it is needed.
        * For strings of length zero the string "" will be returned
        * and no allocation is made.
        * @see https://pkg.go.dev/strings/#Clone
    **/
    static public inline function clone(_s:go.GoString):go.GoString return go._internal.strings.Strings_clone.clone(_s);
    /**
        * Compare returns an integer comparing two strings lexicographically.
        * The result will be 0 if a == b, -1 if a < b, and +1 if a > b.
        * 
        * Compare is included only for symmetry with package bytes.
        * It is usually clearer and always faster to use the built-in
        * string comparison operators ==, <, >, and so on.
        * @see https://pkg.go.dev/strings/#Compare
    **/
    static public inline function compare(_a:go.GoString, _b:go.GoString):go.GoInt return go._internal.strings.Strings_compare.compare(_a, _b);
    /**
        * NewReader returns a new Reader reading from s.
        * It is similar to bytes.NewBufferString but more efficient and non-writable.
        * @see https://pkg.go.dev/strings/#NewReader
    **/
    static public inline function newReader(_s:go.GoString):go.Ref<go._internal.strings.Strings_reader.Reader> return go._internal.strings.Strings_newreader.newReader(_s);
    /**
        * NewReplacer returns a new Replacer from a list of old, new string
        * pairs. Replacements are performed in the order they appear in the
        * target string, without overlapping matches. The old string
        * comparisons are done in argument order.
        * 
        * NewReplacer panics if given an odd number of arguments.
        * @see https://pkg.go.dev/strings/#NewReplacer
    **/
    static public inline function newReplacer(_oldnew:haxe.Rest<go.GoString>):go.Ref<go._internal.strings.Strings_replacer.Replacer> return go._internal.strings.Strings_newreplacer.newReplacer(...[for (i in _oldnew) i]);
    /**
        * Count counts the number of non-overlapping instances of substr in s.
        * If substr is an empty string, Count returns 1 + the number of Unicode code points in s.
        * @see https://pkg.go.dev/strings/#Count
    **/
    static public inline function count(_s:go.GoString, _substr:go.GoString):go.GoInt return go._internal.strings.Strings_count.count(_s, _substr);
    /**
        * Contains reports whether substr is within s.
        * @see https://pkg.go.dev/strings/#Contains
    **/
    static public inline function contains(_s:go.GoString, _substr:go.GoString):Bool return go._internal.strings.Strings_contains.contains(_s, _substr);
    /**
        * ContainsAny reports whether any Unicode code points in chars are within s.
        * @see https://pkg.go.dev/strings/#ContainsAny
    **/
    static public inline function containsAny(_s:go.GoString, _chars:go.GoString):Bool return go._internal.strings.Strings_containsany.containsAny(_s, _chars);
    /**
        * ContainsRune reports whether the Unicode code point r is within s.
        * @see https://pkg.go.dev/strings/#ContainsRune
    **/
    static public inline function containsRune(_s:go.GoString, _r:go.GoInt32):Bool return go._internal.strings.Strings_containsrune.containsRune(_s, _r);
    /**
        * ContainsFunc reports whether any Unicode code points r within s satisfy f(r).
        * @see https://pkg.go.dev/strings/#ContainsFunc
    **/
    static public inline function containsFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):Bool return go._internal.strings.Strings_containsfunc.containsFunc(_s, _f);
    /**
        * LastIndex returns the index of the last instance of substr in s, or -1 if substr is not present in s.
        * @see https://pkg.go.dev/strings/#LastIndex
    **/
    static public inline function lastIndex(_s:go.GoString, _substr:go.GoString):go.GoInt return go._internal.strings.Strings_lastindex.lastIndex(_s, _substr);
    /**
        * IndexByte returns the index of the first instance of c in s, or -1 if c is not present in s.
        * @see https://pkg.go.dev/strings/#IndexByte
    **/
    static public inline function indexByte(_s:go.GoString, _c:go.GoUInt8):go.GoInt return go._internal.strings.Strings_indexbyte.indexByte(_s, _c);
    /**
        * IndexRune returns the index of the first instance of the Unicode code point
        * r, or -1 if rune is not present in s.
        * If r is utf8.RuneError, it returns the first instance of any
        * invalid UTF-8 byte sequence.
        * @see https://pkg.go.dev/strings/#IndexRune
    **/
    static public inline function indexRune(_s:go.GoString, _r:go.GoInt32):go.GoInt return go._internal.strings.Strings_indexrune.indexRune(_s, _r);
    /**
        * IndexAny returns the index of the first instance of any Unicode code point
        * from chars in s, or -1 if no Unicode code point from chars is present in s.
        * @see https://pkg.go.dev/strings/#IndexAny
    **/
    static public inline function indexAny(_s:go.GoString, _chars:go.GoString):go.GoInt return go._internal.strings.Strings_indexany.indexAny(_s, _chars);
    /**
        * LastIndexAny returns the index of the last instance of any Unicode code
        * point from chars in s, or -1 if no Unicode code point from chars is
        * present in s.
        * @see https://pkg.go.dev/strings/#LastIndexAny
    **/
    static public inline function lastIndexAny(_s:go.GoString, _chars:go.GoString):go.GoInt return go._internal.strings.Strings_lastindexany.lastIndexAny(_s, _chars);
    /**
        * LastIndexByte returns the index of the last instance of c in s, or -1 if c is not present in s.
        * @see https://pkg.go.dev/strings/#LastIndexByte
    **/
    static public inline function lastIndexByte(_s:go.GoString, _c:go.GoUInt8):go.GoInt return go._internal.strings.Strings_lastindexbyte.lastIndexByte(_s, _c);
    /**
        * SplitN slices s into substrings separated by sep and returns a slice of
        * the substrings between those separators.
        * 
        * The count determines the number of substrings to return:
        * 
        * 	n > 0: at most n substrings; the last substring will be the unsplit remainder.
        * 	n == 0: the result is nil (zero substrings)
        * 	n < 0: all substrings
        * 
        * Edge cases for s and sep (for example, empty strings) are handled
        * as described in the documentation for Split.
        * 
        * To split around the first instance of a separator, see Cut.
        * @see https://pkg.go.dev/strings/#SplitN
    **/
    static public inline function splitN(_s:go.GoString, _sep:go.GoString, _n:go.GoInt):go.Slice<go.GoString> return go._internal.strings.Strings_splitn.splitN(_s, _sep, _n);
    /**
        * SplitAfterN slices s into substrings after each instance of sep and
        * returns a slice of those substrings.
        * 
        * The count determines the number of substrings to return:
        * 
        * 	n > 0: at most n substrings; the last substring will be the unsplit remainder.
        * 	n == 0: the result is nil (zero substrings)
        * 	n < 0: all substrings
        * 
        * Edge cases for s and sep (for example, empty strings) are handled
        * as described in the documentation for SplitAfter.
        * @see https://pkg.go.dev/strings/#SplitAfterN
    **/
    static public inline function splitAfterN(_s:go.GoString, _sep:go.GoString, _n:go.GoInt):go.Slice<go.GoString> return go._internal.strings.Strings_splitaftern.splitAfterN(_s, _sep, _n);
    /**
        * Split slices s into all substrings separated by sep and returns a slice of
        * the substrings between those separators.
        * 
        * If s does not contain sep and sep is not empty, Split returns a
        * slice of length 1 whose only element is s.
        * 
        * If sep is empty, Split splits after each UTF-8 sequence. If both s
        * and sep are empty, Split returns an empty slice.
        * 
        * It is equivalent to SplitN with a count of -1.
        * 
        * To split around the first instance of a separator, see Cut.
        * @see https://pkg.go.dev/strings/#Split
    **/
    static public inline function split(_s:go.GoString, _sep:go.GoString):go.Slice<go.GoString> return go._internal.strings.Strings_split.split(_s, _sep);
    /**
        * SplitAfter slices s into all substrings after each instance of sep and
        * returns a slice of those substrings.
        * 
        * If s does not contain sep and sep is not empty, SplitAfter returns
        * a slice of length 1 whose only element is s.
        * 
        * If sep is empty, SplitAfter splits after each UTF-8 sequence. If
        * both s and sep are empty, SplitAfter returns an empty slice.
        * 
        * It is equivalent to SplitAfterN with a count of -1.
        * @see https://pkg.go.dev/strings/#SplitAfter
    **/
    static public inline function splitAfter(_s:go.GoString, _sep:go.GoString):go.Slice<go.GoString> return go._internal.strings.Strings_splitafter.splitAfter(_s, _sep);
    /**
        * Fields splits the string s around each instance of one or more consecutive white space
        * characters, as defined by unicode.IsSpace, returning a slice of substrings of s or an
        * empty slice if s contains only white space.
        * @see https://pkg.go.dev/strings/#Fields
    **/
    static public inline function fields(_s:go.GoString):go.Slice<go.GoString> return go._internal.strings.Strings_fields.fields(_s);
    /**
        * FieldsFunc splits the string s at each run of Unicode code points c satisfying f(c)
        * and returns an array of slices of s. If all code points in s satisfy f(c) or the
        * string is empty, an empty slice is returned.
        * 
        * FieldsFunc makes no guarantees about the order in which it calls f(c)
        * and assumes that f always returns the same value for a given c.
        * @see https://pkg.go.dev/strings/#FieldsFunc
    **/
    static public inline function fieldsFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):go.Slice<go.GoString> return go._internal.strings.Strings_fieldsfunc.fieldsFunc(_s, _f);
    /**
        * Join concatenates the elements of its first argument to create a single string. The separator
        * string sep is placed between elements in the resulting string.
        * @see https://pkg.go.dev/strings/#Join
    **/
    static public inline function join(_elems:go.Slice<go.GoString>, _sep:go.GoString):go.GoString return go._internal.strings.Strings_join.join(_elems, _sep);
    /**
        * HasPrefix tests whether the string s begins with prefix.
        * @see https://pkg.go.dev/strings/#HasPrefix
    **/
    static public inline function hasPrefix(_s:go.GoString, _prefix:go.GoString):Bool return go._internal.strings.Strings_hasprefix.hasPrefix(_s, _prefix);
    /**
        * HasSuffix tests whether the string s ends with suffix.
        * @see https://pkg.go.dev/strings/#HasSuffix
    **/
    static public inline function hasSuffix(_s:go.GoString, _suffix:go.GoString):Bool return go._internal.strings.Strings_hassuffix.hasSuffix(_s, _suffix);
    /**
        * Map returns a copy of the string s with all its characters modified
        * according to the mapping function. If mapping returns a negative value, the character is
        * dropped from the string with no replacement.
        * @see https://pkg.go.dev/strings/#Map_
    **/
    static public inline function map_(_mapping:go.GoInt32 -> go.GoInt32, _s:go.GoString):go.GoString return go._internal.strings.Strings_map_.map_(_mapping, _s);
    /**
        * Repeat returns a new string consisting of count copies of the string s.
        * 
        * It panics if count is negative or if the result of (len(s) * count)
        * overflows.
        * @see https://pkg.go.dev/strings/#Repeat
    **/
    static public inline function repeat(_s:go.GoString, _count:go.GoInt):go.GoString return go._internal.strings.Strings_repeat.repeat(_s, _count);
    /**
        * ToUpper returns s with all Unicode letters mapped to their upper case.
        * @see https://pkg.go.dev/strings/#ToUpper
    **/
    static public inline function toUpper(_s:go.GoString):go.GoString return go._internal.strings.Strings_toupper.toUpper(_s);
    /**
        * ToLower returns s with all Unicode letters mapped to their lower case.
        * @see https://pkg.go.dev/strings/#ToLower
    **/
    static public inline function toLower(_s:go.GoString):go.GoString return go._internal.strings.Strings_tolower.toLower(_s);
    /**
        * ToTitle returns a copy of the string s with all Unicode letters mapped to
        * their Unicode title case.
        * @see https://pkg.go.dev/strings/#ToTitle
    **/
    static public inline function toTitle(_s:go.GoString):go.GoString return go._internal.strings.Strings_totitle.toTitle(_s);
    /**
        * ToUpperSpecial returns a copy of the string s with all Unicode letters mapped to their
        * upper case using the case mapping specified by c.
        * @see https://pkg.go.dev/strings/#ToUpperSpecial
    **/
    static public inline function toUpperSpecial(_c:go._internal.unicode.Unicode_specialcase.SpecialCase, _s:go.GoString):go.GoString return go._internal.strings.Strings_toupperspecial.toUpperSpecial(_c, _s);
    /**
        * ToLowerSpecial returns a copy of the string s with all Unicode letters mapped to their
        * lower case using the case mapping specified by c.
        * @see https://pkg.go.dev/strings/#ToLowerSpecial
    **/
    static public inline function toLowerSpecial(_c:go._internal.unicode.Unicode_specialcase.SpecialCase, _s:go.GoString):go.GoString return go._internal.strings.Strings_tolowerspecial.toLowerSpecial(_c, _s);
    /**
        * ToTitleSpecial returns a copy of the string s with all Unicode letters mapped to their
        * Unicode title case, giving priority to the special casing rules.
        * @see https://pkg.go.dev/strings/#ToTitleSpecial
    **/
    static public inline function toTitleSpecial(_c:go._internal.unicode.Unicode_specialcase.SpecialCase, _s:go.GoString):go.GoString return go._internal.strings.Strings_totitlespecial.toTitleSpecial(_c, _s);
    /**
        * ToValidUTF8 returns a copy of the string s with each run of invalid UTF-8 byte sequences
        * replaced by the replacement string, which may be empty.
        * @see https://pkg.go.dev/strings/#ToValidUTF8
    **/
    static public inline function toValidUTF8(_s:go.GoString, _replacement:go.GoString):go.GoString return go._internal.strings.Strings_tovalidutf8.toValidUTF8(_s, _replacement);
    /**
        * Title returns a copy of the string s with all Unicode letters that begin words
        * mapped to their Unicode title case.
        * 
        * Deprecated: The rule Title uses for word boundaries does not handle Unicode
        * punctuation properly. Use golang.org/x/text/cases instead.
        * @see https://pkg.go.dev/strings/#Title
    **/
    static public inline function title(_s:go.GoString):go.GoString return go._internal.strings.Strings_title.title(_s);
    /**
        * TrimLeftFunc returns a slice of the string s with all leading
        * Unicode code points c satisfying f(c) removed.
        * @see https://pkg.go.dev/strings/#TrimLeftFunc
    **/
    static public inline function trimLeftFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):go.GoString return go._internal.strings.Strings_trimleftfunc.trimLeftFunc(_s, _f);
    /**
        * TrimRightFunc returns a slice of the string s with all trailing
        * Unicode code points c satisfying f(c) removed.
        * @see https://pkg.go.dev/strings/#TrimRightFunc
    **/
    static public inline function trimRightFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):go.GoString return go._internal.strings.Strings_trimrightfunc.trimRightFunc(_s, _f);
    /**
        * TrimFunc returns a slice of the string s with all leading
        * and trailing Unicode code points c satisfying f(c) removed.
        * @see https://pkg.go.dev/strings/#TrimFunc
    **/
    static public inline function trimFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):go.GoString return go._internal.strings.Strings_trimfunc.trimFunc(_s, _f);
    /**
        * IndexFunc returns the index into s of the first Unicode
        * code point satisfying f(c), or -1 if none do.
        * @see https://pkg.go.dev/strings/#IndexFunc
    **/
    static public inline function indexFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):go.GoInt return go._internal.strings.Strings_indexfunc.indexFunc(_s, _f);
    /**
        * LastIndexFunc returns the index into s of the last
        * Unicode code point satisfying f(c), or -1 if none do.
        * @see https://pkg.go.dev/strings/#LastIndexFunc
    **/
    static public inline function lastIndexFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):go.GoInt return go._internal.strings.Strings_lastindexfunc.lastIndexFunc(_s, _f);
    /**
        * Trim returns a slice of the string s with all leading and
        * trailing Unicode code points contained in cutset removed.
        * @see https://pkg.go.dev/strings/#Trim
    **/
    static public inline function trim(_s:go.GoString, _cutset:go.GoString):go.GoString return go._internal.strings.Strings_trim.trim(_s, _cutset);
    /**
        * TrimLeft returns a slice of the string s with all leading
        * Unicode code points contained in cutset removed.
        * 
        * To remove a prefix, use TrimPrefix instead.
        * @see https://pkg.go.dev/strings/#TrimLeft
    **/
    static public inline function trimLeft(_s:go.GoString, _cutset:go.GoString):go.GoString return go._internal.strings.Strings_trimleft.trimLeft(_s, _cutset);
    /**
        * TrimRight returns a slice of the string s, with all trailing
        * Unicode code points contained in cutset removed.
        * 
        * To remove a suffix, use TrimSuffix instead.
        * @see https://pkg.go.dev/strings/#TrimRight
    **/
    static public inline function trimRight(_s:go.GoString, _cutset:go.GoString):go.GoString return go._internal.strings.Strings_trimright.trimRight(_s, _cutset);
    /**
        * TrimSpace returns a slice of the string s, with all leading
        * and trailing white space removed, as defined by Unicode.
        * @see https://pkg.go.dev/strings/#TrimSpace
    **/
    static public inline function trimSpace(_s:go.GoString):go.GoString return go._internal.strings.Strings_trimspace.trimSpace(_s);
    /**
        * TrimPrefix returns s without the provided leading prefix string.
        * If s doesn't start with prefix, s is returned unchanged.
        * @see https://pkg.go.dev/strings/#TrimPrefix
    **/
    static public inline function trimPrefix(_s:go.GoString, _prefix:go.GoString):go.GoString return go._internal.strings.Strings_trimprefix.trimPrefix(_s, _prefix);
    /**
        * TrimSuffix returns s without the provided trailing suffix string.
        * If s doesn't end with suffix, s is returned unchanged.
        * @see https://pkg.go.dev/strings/#TrimSuffix
    **/
    static public inline function trimSuffix(_s:go.GoString, _suffix:go.GoString):go.GoString return go._internal.strings.Strings_trimsuffix.trimSuffix(_s, _suffix);
    /**
        * Replace returns a copy of the string s with the first n
        * non-overlapping instances of old replaced by new.
        * If old is empty, it matches at the beginning of the string
        * and after each UTF-8 sequence, yielding up to k+1 replacements
        * for a k-rune string.
        * If n < 0, there is no limit on the number of replacements.
        * @see https://pkg.go.dev/strings/#Replace
    **/
    static public inline function replace(_s:go.GoString, _old:go.GoString, _new_:go.GoString, _n:go.GoInt):go.GoString return go._internal.strings.Strings_replace.replace(_s, _old, _new_, _n);
    /**
        * ReplaceAll returns a copy of the string s with all
        * non-overlapping instances of old replaced by new.
        * If old is empty, it matches at the beginning of the string
        * and after each UTF-8 sequence, yielding up to k+1 replacements
        * for a k-rune string.
        * @see https://pkg.go.dev/strings/#ReplaceAll
    **/
    static public inline function replaceAll(_s:go.GoString, _old:go.GoString, _new_:go.GoString):go.GoString return go._internal.strings.Strings_replaceall.replaceAll(_s, _old, _new_);
    /**
        * EqualFold reports whether s and t, interpreted as UTF-8 strings,
        * are equal under simple Unicode case-folding, which is a more general
        * form of case-insensitivity.
        * @see https://pkg.go.dev/strings/#EqualFold
    **/
    static public inline function equalFold(_s:go.GoString, _t:go.GoString):Bool return go._internal.strings.Strings_equalfold.equalFold(_s, _t);
    /**
        * Index returns the index of the first instance of substr in s, or -1 if substr is not present in s.
        * @see https://pkg.go.dev/strings/#Index
    **/
    static public inline function index(_s:go.GoString, _substr:go.GoString):go.GoInt return go._internal.strings.Strings_index.index(_s, _substr);
    /**
        * Cut slices s around the first instance of sep,
        * returning the text before and after sep.
        * The found result reports whether sep appears in s.
        * If sep does not appear in s, cut returns s, "", false.
        * @see https://pkg.go.dev/strings/#Cut
    **/
    static public inline function cut(_s:go.GoString, _sep:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } return go._internal.strings.Strings_cut.cut(_s, _sep);
    /**
        * CutPrefix returns s without the provided leading prefix string
        * and reports whether it found the prefix.
        * If s doesn't start with prefix, CutPrefix returns s, false.
        * If prefix is the empty string, CutPrefix returns s, true.
        * @see https://pkg.go.dev/strings/#CutPrefix
    **/
    static public inline function cutPrefix(_s:go.GoString, _prefix:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } return go._internal.strings.Strings_cutprefix.cutPrefix(_s, _prefix);
    /**
        * CutSuffix returns s without the provided ending suffix string
        * and reports whether it found the suffix.
        * If s doesn't end with suffix, CutSuffix returns s, false.
        * If suffix is the empty string, CutSuffix returns s, true.
        * @see https://pkg.go.dev/strings/#CutSuffix
    **/
    static public inline function cutSuffix(_s:go.GoString, _suffix:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } return go._internal.strings.Strings_cutsuffix.cutSuffix(_s, _suffix);
}
