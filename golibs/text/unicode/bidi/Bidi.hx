package text.unicode.bidi;
/**
    * LeftToRight indicates the text contains no right-to-left characters and
    * that either there are some left-to-right characters or the option
    * DefaultDirection(LeftToRight) was passed.
    
    
**/
var leftToRight : Direction = 0i64;
/**
    * RightToLeft indicates the text contains no left-to-right characters and
    * that either there are some right-to-left characters or the option
    * DefaultDirection(RightToLeft) was passed.
    
    
**/
var rightToLeft : Direction = 1i64;
/**
    * Mixed indicates text contains both left-to-right and right-to-left
    * characters.
    
    
**/
var mixed : Direction = 2i64;
/**
    * Neutral means that text contains no left-to-right and right-to-left
    * characters and that no default direction has been set.
    
    
**/
var neutral : Direction = 3i64;
/**
    * UnicodeVersion is the Unicode version from which the tables in this package are derived.
    
    
**/
var unicodeVersion : go.GoString = ("15.0.0" : go.GoString);
/**
    
    
    * LeftToRight
**/
var l : Class_ = 0i64;
/**
    
    
    * RightToLeft
**/
var r : Class_ = 1i64;
/**
    
    
    * EuropeanNumber
**/
var eN : Class_ = 2i64;
/**
    
    
    * EuropeanSeparator
**/
var eS : Class_ = 3i64;
/**
    
    
    * EuropeanTerminator
**/
var eT : Class_ = 4i64;
/**
    
    
    * ArabicNumber
**/
var aN : Class_ = 5i64;
/**
    
    
    * CommonSeparator
**/
var cS : Class_ = 6i64;
/**
    
    
    * ParagraphSeparator
**/
var b : Class_ = 7i64;
/**
    
    
    * SegmentSeparator
**/
var s : Class_ = 8i64;
/**
    
    
    * WhiteSpace
**/
var wS : Class_ = 9i64;
/**
    
    
    * OtherNeutral
**/
var oN : Class_ = 10i64;
/**
    
    
    * BoundaryNeutral
**/
var bN : Class_ = 11i64;
/**
    
    
    * NonspacingMark
**/
var nSM : Class_ = 12i64;
/**
    
    
    * ArabicLetter
**/
var aL : Class_ = 13i64;
/**
    
    
    * Control LRO - PDI
**/
var control : Class_ = 14i64;
/**
    
    
    * LeftToRightOverride
**/
var lRO : Class_ = 16i64;
/**
    
    
    * RightToLeftOverride
**/
var rLO : Class_ = 17i64;
/**
    
    
    * LeftToRightEmbedding
**/
var lRE : Class_ = 18i64;
/**
    
    
    * RightToLeftEmbedding
**/
var rLE : Class_ = 19i64;
/**
    
    
    * PopDirectionalFormat
**/
var pDF : Class_ = 20i64;
/**
    
    
    * LeftToRightIsolate
**/
var lRI : Class_ = 21i64;
/**
    
    
    * RightToLeftIsolate
**/
var rLI : Class_ = 22i64;
/**
    
    
    * FirstStrongIsolate
**/
var fSI : Class_ = 23i64;
/**
    
    
    * PopDirectionalIsolate
**/
var pDI : Class_ = 24i64;
/**
    * A Paragraph holds a single Paragraph for Bidi processing.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#Paragraph
**/
@:eager typedef Paragraph = _internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph;
/**
    * An Ordering holds the computed visual order of runs of a Paragraph. Calling
    * SetBytes or SetString on the originating Paragraph invalidates an Ordering.
    * The methods of an Ordering should only be called by one goroutine at a time.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#Ordering
**/
@:eager typedef Ordering = _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering;
/**
    * A Run is a continuous sequence of characters of a single direction.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#Run
**/
@:eager typedef Run = _internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run;
/**
    * Properties provides access to BiDi properties of runes.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#Properties
**/
@:eager typedef Properties = _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties;
/**
    * A Direction indicates the overall flow of text.
    * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#Direction
**/
@:eager typedef Direction = _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction;
/**
    * An Option is an option for Bidi processing.
    * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#Option
**/
@:eager typedef Option = _internal.golangdotorg.x.text.unicode.bidi.Bidi_option.Option;
/**
    * Class is the Unicode BiDi class. Each rune has a single class.
    * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#Class_
**/
@:eager typedef Class_ = _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_;
@:eager typedef Paragraph_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph_asinterface.Paragraph_asInterface;
@:eager typedef ParagraphPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraphpointer.ParagraphPointer;
@:eager typedef Ordering_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering_asinterface.Ordering_asInterface;
@:eager typedef OrderingPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_orderingpointer.OrderingPointer;
@:eager typedef Run_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_run_asinterface.Run_asInterface;
@:eager typedef RunPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_runpointer.RunPointer;
@:eager typedef Properties_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties_asinterface.Properties_asInterface;
@:eager typedef PropertiesPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_propertiespointer.PropertiesPointer;
@:eager typedef Direction_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction_asinterface.Direction_asInterface;
@:eager typedef DirectionPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_directionpointer.DirectionPointer;
@:eager typedef Option_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_option_asinterface.Option_asInterface;
@:eager typedef OptionPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_optionpointer.OptionPointer;
@:eager typedef Class__asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_class__asinterface.Class__asInterface;
@:eager typedef Class_Pointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_pointer.Class_Pointer;
@:eager typedef ParagraphPointer_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraphpointer_asinterface.ParagraphPointer_asInterface;
@:eager typedef ParagraphPointerPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraphpointerpointer.ParagraphPointerPointer;
@:eager typedef OrderingPointer_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_orderingpointer_asinterface.OrderingPointer_asInterface;
@:eager typedef OrderingPointerPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_orderingpointerpointer.OrderingPointerPointer;
@:eager typedef RunPointer_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_runpointer_asinterface.RunPointer_asInterface;
@:eager typedef RunPointerPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_runpointerpointer.RunPointerPointer;
@:eager typedef PropertiesPointer_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_propertiespointer_asinterface.PropertiesPointer_asInterface;
@:eager typedef PropertiesPointerPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_propertiespointerpointer.PropertiesPointerPointer;
@:eager typedef DirectionPointer_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_directionpointer_asinterface.DirectionPointer_asInterface;
@:eager typedef DirectionPointerPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_directionpointerpointer.DirectionPointerPointer;
@:eager typedef OptionPointer_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_optionpointer_asinterface.OptionPointer_asInterface;
@:eager typedef OptionPointerPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_optionpointerpointer.OptionPointerPointer;
@:eager typedef Class_Pointer_asInterface = _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_pointer_asinterface.Class_Pointer_asInterface;
@:eager typedef Class_PointerPointer = _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_pointerpointer.Class_PointerPointer;
/**
    * Package bidi contains functionality for bidirectional text support.
    * 
    * See https://www.unicode.org/reports/tr9.
    * 
    * NOTE: UNDER CONSTRUCTION. This API may change in backwards incompatible ways
    * and without notice.
**/
class Bidi {
    /**
        * DefaultDirection sets the default direction for a Paragraph. The direction is
        * overridden if the text contains directional characters.
        * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#DefaultDirection
    **/
    static public inline function defaultDirection(_d:Direction):_internal.golangdotorg.x.text.unicode.bidi.Bidi_option.Option return _internal.golangdotorg.x.text.unicode.bidi.Bidi_defaultdirection.defaultDirection(_d);
    /**
        * AppendReverse reverses the order of characters of in, appends them to out,
        * and returns the result. Modifiers will still follow the runes they modify.
        * Brackets are replaced with their counterparts.
        * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#AppendReverse
    **/
    static public inline function appendReverse(_out:go.Slice<go.GoUInt8>, _in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return _internal.golangdotorg.x.text.unicode.bidi.Bidi_appendreverse.appendReverse(_out, _in);
    /**
        * ReverseString reverses the order of characters in s and returns a new string.
        * Modifiers will still follow the runes they modify. Brackets are replaced with
        * their counterparts.
        * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#ReverseString
    **/
    static public inline function reverseString(_s:go.GoString):go.GoString return _internal.golangdotorg.x.text.unicode.bidi.Bidi_reversestring.reverseString(_s);
    /**
        * LookupRune returns properties for r.
        * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#LookupRune
    **/
    static public inline function lookupRune(_r:go.GoInt32):{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } return _internal.golangdotorg.x.text.unicode.bidi.Bidi_lookuprune.lookupRune(_r);
    /**
        * Lookup returns properties for the first rune in s and the width in bytes of
        * its encoding. The size will be 0 if s does not hold enough bytes to complete
        * the encoding.
        * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#Lookup
    **/
    static public inline function lookup(_s:go.Slice<go.GoUInt8>):{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } return _internal.golangdotorg.x.text.unicode.bidi.Bidi_lookup.lookup(_s);
    /**
        * LookupString returns properties for the first rune in s and the width in
        * bytes of its encoding. The size will be 0 if s does not hold enough bytes to
        * complete the encoding.
        * @see https://pkg.go.dev/angdotorg/x/text/unicode/bidi/#LookupString
    **/
    static public inline function lookupString(_s:go.GoString):{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties; var _1 : go.GoInt; } return _internal.golangdotorg.x.text.unicode.bidi.Bidi_lookupstring.lookupString(_s);
}
