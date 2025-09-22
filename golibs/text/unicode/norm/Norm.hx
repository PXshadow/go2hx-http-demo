package text.unicode.norm;
/**
    * GraphemeJoiner is inserted after maxNonStarters non-starter runes.
    
    
**/
var graphemeJoiner : go.GoString = ("͏" : go.GoString);
/**
    * MaxSegmentSize is the maximum size of a byte buffer needed to consider any
    * sequence of starter and non-starter runes for the purpose of normalization.
    
    
**/
var maxSegmentSize : go.GoUInt64 = 128i64;
/**
    
    
    
**/
var nFC : Form = 0i64;
/**
    
    
    
**/
var nFD : Form = 1i64;
/**
    
    
    
**/
var nFKC : Form = 2i64;
/**
    
    
    
**/
var nFKD : Form = 3i64;
/**
    * Version is the Unicode edition from which the tables are derived.
    
    
**/
var version : go.GoString = ("15.0.0" : go.GoString);
/**
    * MaxTransformChunkSize indicates the maximum number of bytes that Transform
    * may need to write atomically for any Form. Making a destination buffer at
    * least this size ensures that Transform can always make progress and that
    * the user does not need to grow the buffer on an ErrShortDst.
    
    
**/
var maxTransformChunkSize : go.GoUInt64 = 155i64;
/**
    * Properties provides access to normalization properties of a rune.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/unicode/norm/#Properties
**/
@:eager typedef Properties = _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties;
/**
    * An Iter iterates over a string or byte slice, while normalizing it
    * to a given Form.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/unicode/norm/#Iter
**/
@:eager typedef Iter = _internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter;
/**
    * A Form denotes a canonical representation of Unicode code points.
    * The Unicode-defined normalization and equivalence forms are:
    * 
    * 	NFC   Unicode Normalization Form C
    * 	NFD   Unicode Normalization Form D
    * 	NFKC  Unicode Normalization Form KC
    * 	NFKD  Unicode Normalization Form KD
    * 
    * For a Form f, this documentation uses the notation f(x) to mean
    * the bytes or string x converted to the given form.
    * A position n in x is called a boundary if conversion to the form can
    * proceed independently on both sides:
    * 
    * 	f(x) == append(f(x[0:n]), f(x[n:])...)
    * 
    * References: https://unicode.org/reports/tr15/ and
    * https://unicode.org/notes/tn5/.
    * @see https://pkg.go.dev/angdotorg/x/text/unicode/norm/#Form
**/
@:eager typedef Form = _internal.golangdotorg.x.text.unicode.norm.Norm_form.Form;
@:eager typedef Properties_asInterface = _internal.golangdotorg.x.text.unicode.norm.Norm_properties_asinterface.Properties_asInterface;
@:eager typedef PropertiesPointer = _internal.golangdotorg.x.text.unicode.norm.Norm_propertiespointer.PropertiesPointer;
@:eager typedef Iter_asInterface = _internal.golangdotorg.x.text.unicode.norm.Norm_iter_asinterface.Iter_asInterface;
@:eager typedef IterPointer = _internal.golangdotorg.x.text.unicode.norm.Norm_iterpointer.IterPointer;
@:eager typedef Form_asInterface = _internal.golangdotorg.x.text.unicode.norm.Norm_form_asinterface.Form_asInterface;
@:eager typedef FormPointer = _internal.golangdotorg.x.text.unicode.norm.Norm_formpointer.FormPointer;
@:eager typedef PropertiesPointer_asInterface = _internal.golangdotorg.x.text.unicode.norm.Norm_propertiespointer_asinterface.PropertiesPointer_asInterface;
@:eager typedef PropertiesPointerPointer = _internal.golangdotorg.x.text.unicode.norm.Norm_propertiespointerpointer.PropertiesPointerPointer;
@:eager typedef IterPointer_asInterface = _internal.golangdotorg.x.text.unicode.norm.Norm_iterpointer_asinterface.IterPointer_asInterface;
@:eager typedef IterPointerPointer = _internal.golangdotorg.x.text.unicode.norm.Norm_iterpointerpointer.IterPointerPointer;
@:eager typedef FormPointer_asInterface = _internal.golangdotorg.x.text.unicode.norm.Norm_formpointer_asinterface.FormPointer_asInterface;
@:eager typedef FormPointerPointer = _internal.golangdotorg.x.text.unicode.norm.Norm_formpointerpointer.FormPointerPointer;
/**
    * Package norm contains types and functions for normalizing Unicode strings.
**/
class Norm {

}
