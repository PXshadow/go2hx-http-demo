package go.encoding.asn1;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagBoolean : go.GoUInt64 = 1i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagInteger : go.GoUInt64 = 2i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagBitString : go.GoUInt64 = 3i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagOctetString : go.GoUInt64 = 4i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagNull : go.GoUInt64 = 5i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagOID : go.GoUInt64 = 6i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagEnum : go.GoUInt64 = 10i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagUTF8String : go.GoUInt64 = 12i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagSequence : go.GoUInt64 = 16i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagSet : go.GoUInt64 = 17i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagNumericString : go.GoUInt64 = 18i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagPrintableString : go.GoUInt64 = 19i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagT61String : go.GoUInt64 = 20i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagIA5String : go.GoUInt64 = 22i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagUTCTime : go.GoUInt64 = 23i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagGeneralizedTime : go.GoUInt64 = 24i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagGeneralString : go.GoUInt64 = 27i64;
/**
    * ASN.1 tags represent the type of the following object.
    
    
**/
var tagBMPString : go.GoUInt64 = 30i64;
/**
    * ASN.1 class types represent the namespace of the tag.
    
    
**/
var classUniversal : go.GoUInt64 = 0i64;
/**
    * ASN.1 class types represent the namespace of the tag.
    
    
**/
var classApplication : go.GoUInt64 = 1i64;
/**
    * ASN.1 class types represent the namespace of the tag.
    
    
**/
var classContextSpecific : go.GoUInt64 = 2i64;
/**
    * ASN.1 class types represent the namespace of the tag.
    
    
**/
var classPrivate : go.GoUInt64 = 3i64;
/**
    * NullRawValue is a RawValue with its Tag set to the ASN.1 NULL type tag (5).
    
    
**/
var nullRawValue(get, set) : RawValue;
private function get_nullRawValue():RawValue return go._internal.encoding.asn1.Asn1_nullrawvalue.nullRawValue;
private function set_nullRawValue(v:RawValue):go._internal.encoding.asn1.Asn1_rawvalue.RawValue {
    go._internal.encoding.asn1.Asn1_nullrawvalue.nullRawValue = v;
    return v;
}
/**
    * NullBytes contains bytes representing the DER-encoded ASN.1 NULL type.
    
    
**/
var nullBytes(get, set) : go.Slice<go.GoUInt8>;
private function get_nullBytes():go.Slice<go.GoUInt8> return go._internal.encoding.asn1.Asn1_nullbytes.nullBytes;
private function set_nullBytes(v:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
    go._internal.encoding.asn1.Asn1_nullbytes.nullBytes = v;
    return v;
}
/**
    * A StructuralError suggests that the ASN.1 data is valid, but the Go type
    * which is receiving it doesn't match.
    
    
    * @see https://pkg.go.dev/encoding/asn1/#StructuralError
**/
@:eager typedef StructuralError = go._internal.encoding.asn1.Asn1_structuralerror.StructuralError;
/**
    * A SyntaxError suggests that the ASN.1 data is invalid.
    
    
    * @see https://pkg.go.dev/encoding/asn1/#SyntaxError
**/
@:eager typedef SyntaxError = go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError;
/**
    * BitString is the structure to use when you want an ASN.1 BIT STRING type. A
    * bit string is padded up to the nearest byte in memory and the number of
    * valid bits is recorded. Padding bits will be zero.
    
    
    * @see https://pkg.go.dev/encoding/asn1/#BitString
**/
@:eager typedef BitString = go._internal.encoding.asn1.Asn1_bitstring.BitString;
/**
    * A RawValue represents an undecoded ASN.1 object.
    
    
    * @see https://pkg.go.dev/encoding/asn1/#RawValue
**/
@:eager typedef RawValue = go._internal.encoding.asn1.Asn1_rawvalue.RawValue;
/**
    * An ObjectIdentifier represents an ASN.1 OBJECT IDENTIFIER.
    * @see https://pkg.go.dev/encoding/asn1/#ObjectIdentifier
**/
@:eager typedef ObjectIdentifier = go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier;
/**
    * An Enumerated is represented as a plain int.
    * @see https://pkg.go.dev/encoding/asn1/#Enumerated
**/
@:eager typedef Enumerated = go._internal.encoding.asn1.Asn1_enumerated.Enumerated;
/**
    * A Flag accepts any data and is set to true if present.
    * @see https://pkg.go.dev/encoding/asn1/#Flag
**/
@:eager typedef Flag = go._internal.encoding.asn1.Asn1_flag.Flag;
/**
    * RawContent is used to signal that the undecoded, DER data needs to be
    * preserved for a struct. To use it, the first field of the struct must have
    * this type. It's an error for any of the other fields to have this type.
    * @see https://pkg.go.dev/encoding/asn1/#RawContent
**/
@:eager typedef RawContent = go._internal.encoding.asn1.Asn1_rawcontent.RawContent;
@:eager typedef StructuralError_asInterface = go._internal.encoding.asn1.Asn1_structuralerror_asinterface.StructuralError_asInterface;
@:eager typedef StructuralErrorPointer = go._internal.encoding.asn1.Asn1_structuralerrorpointer.StructuralErrorPointer;
@:eager typedef SyntaxError_asInterface = go._internal.encoding.asn1.Asn1_syntaxerror_asinterface.SyntaxError_asInterface;
@:eager typedef SyntaxErrorPointer = go._internal.encoding.asn1.Asn1_syntaxerrorpointer.SyntaxErrorPointer;
@:eager typedef BitString_asInterface = go._internal.encoding.asn1.Asn1_bitstring_asinterface.BitString_asInterface;
@:eager typedef BitStringPointer = go._internal.encoding.asn1.Asn1_bitstringpointer.BitStringPointer;
@:eager typedef RawValue_asInterface = go._internal.encoding.asn1.Asn1_rawvalue_asinterface.RawValue_asInterface;
@:eager typedef RawValuePointer = go._internal.encoding.asn1.Asn1_rawvaluepointer.RawValuePointer;
@:eager typedef ObjectIdentifier_asInterface = go._internal.encoding.asn1.Asn1_objectidentifier_asinterface.ObjectIdentifier_asInterface;
@:eager typedef ObjectIdentifierPointer = go._internal.encoding.asn1.Asn1_objectidentifierpointer.ObjectIdentifierPointer;
@:eager typedef Enumerated_asInterface = go._internal.encoding.asn1.Asn1_enumerated_asinterface.Enumerated_asInterface;
@:eager typedef EnumeratedPointer = go._internal.encoding.asn1.Asn1_enumeratedpointer.EnumeratedPointer;
@:eager typedef Flag_asInterface = go._internal.encoding.asn1.Asn1_flag_asinterface.Flag_asInterface;
@:eager typedef FlagPointer = go._internal.encoding.asn1.Asn1_flagpointer.FlagPointer;
@:eager typedef RawContent_asInterface = go._internal.encoding.asn1.Asn1_rawcontent_asinterface.RawContent_asInterface;
@:eager typedef RawContentPointer = go._internal.encoding.asn1.Asn1_rawcontentpointer.RawContentPointer;
@:eager typedef StructuralErrorPointer_asInterface = go._internal.encoding.asn1.Asn1_structuralerrorpointer_asinterface.StructuralErrorPointer_asInterface;
@:eager typedef StructuralErrorPointerPointer = go._internal.encoding.asn1.Asn1_structuralerrorpointerpointer.StructuralErrorPointerPointer;
@:eager typedef SyntaxErrorPointer_asInterface = go._internal.encoding.asn1.Asn1_syntaxerrorpointer_asinterface.SyntaxErrorPointer_asInterface;
@:eager typedef SyntaxErrorPointerPointer = go._internal.encoding.asn1.Asn1_syntaxerrorpointerpointer.SyntaxErrorPointerPointer;
@:eager typedef BitStringPointer_asInterface = go._internal.encoding.asn1.Asn1_bitstringpointer_asinterface.BitStringPointer_asInterface;
@:eager typedef BitStringPointerPointer = go._internal.encoding.asn1.Asn1_bitstringpointerpointer.BitStringPointerPointer;
@:eager typedef RawValuePointer_asInterface = go._internal.encoding.asn1.Asn1_rawvaluepointer_asinterface.RawValuePointer_asInterface;
@:eager typedef RawValuePointerPointer = go._internal.encoding.asn1.Asn1_rawvaluepointerpointer.RawValuePointerPointer;
@:eager typedef ObjectIdentifierPointer_asInterface = go._internal.encoding.asn1.Asn1_objectidentifierpointer_asinterface.ObjectIdentifierPointer_asInterface;
@:eager typedef ObjectIdentifierPointerPointer = go._internal.encoding.asn1.Asn1_objectidentifierpointerpointer.ObjectIdentifierPointerPointer;
@:eager typedef EnumeratedPointer_asInterface = go._internal.encoding.asn1.Asn1_enumeratedpointer_asinterface.EnumeratedPointer_asInterface;
@:eager typedef EnumeratedPointerPointer = go._internal.encoding.asn1.Asn1_enumeratedpointerpointer.EnumeratedPointerPointer;
@:eager typedef FlagPointer_asInterface = go._internal.encoding.asn1.Asn1_flagpointer_asinterface.FlagPointer_asInterface;
@:eager typedef FlagPointerPointer = go._internal.encoding.asn1.Asn1_flagpointerpointer.FlagPointerPointer;
@:eager typedef RawContentPointer_asInterface = go._internal.encoding.asn1.Asn1_rawcontentpointer_asinterface.RawContentPointer_asInterface;
@:eager typedef RawContentPointerPointer = go._internal.encoding.asn1.Asn1_rawcontentpointerpointer.RawContentPointerPointer;
/**
    * Package asn1 implements parsing of DER-encoded ASN.1 data structures,
    * as defined in ITU-T Rec X.690.
    * 
    * See also “A Layman's Guide to a Subset of ASN.1, BER, and DER,”
    * http://luca.ntop.org/Teaching/Appunti/asn1.html.
**/
class Asn1 {
    /**
        * Unmarshal parses the DER-encoded ASN.1 data structure b
        * and uses the reflect package to fill in an arbitrary value pointed at by val.
        * Because Unmarshal uses the reflect package, the structs
        * being written to must use upper case field names. If val
        * is nil or not a pointer, Unmarshal returns an error.
        * 
        * After parsing b, any bytes that were leftover and not used to fill
        * val will be returned in rest. When parsing a SEQUENCE into a struct,
        * any trailing elements of the SEQUENCE that do not have matching
        * fields in val will not be included in rest, as these are considered
        * valid elements of the SEQUENCE and not trailing data.
        * 
        * An ASN.1 INTEGER can be written to an int, int32, int64,
        * or *big.Int (from the math/big package).
        * If the encoded value does not fit in the Go type,
        * Unmarshal returns a parse error.
        * 
        * An ASN.1 BIT STRING can be written to a BitString.
        * 
        * An ASN.1 OCTET STRING can be written to a []byte.
        * 
        * An ASN.1 OBJECT IDENTIFIER can be written to an
        * ObjectIdentifier.
        * 
        * An ASN.1 ENUMERATED can be written to an Enumerated.
        * 
        * An ASN.1 UTCTIME or GENERALIZEDTIME can be written to a time.Time.
        * 
        * An ASN.1 PrintableString, IA5String, or NumericString can be written to a string.
        * 
        * Any of the above ASN.1 values can be written to an interface{}.
        * The value stored in the interface has the corresponding Go type.
        * For integers, that type is int64.
        * 
        * An ASN.1 SEQUENCE OF x or SET OF x can be written
        * to a slice if an x can be written to the slice's element type.
        * 
        * An ASN.1 SEQUENCE or SET can be written to a struct
        * if each of the elements in the sequence can be
        * written to the corresponding element in the struct.
        * 
        * The following tags on struct fields have special meaning to Unmarshal:
        * 
        * 	application specifies that an APPLICATION tag is used
        * 	private     specifies that a PRIVATE tag is used
        * 	default:x   sets the default value for optional integer fields (only used if optional is also present)
        * 	explicit    specifies that an additional, explicit tag wraps the implicit one
        * 	optional    marks the field as ASN.1 OPTIONAL
        * 	set         causes a SET, rather than a SEQUENCE type to be expected
        * 	tag:x       specifies the ASN.1 tag number; implies ASN.1 CONTEXT SPECIFIC
        * 
        * When decoding an ASN.1 value with an IMPLICIT tag into a string field,
        * Unmarshal will default to a PrintableString, which doesn't support
        * characters such as '@' and '&'. To force other encodings, use the following
        * tags:
        * 
        * 	ia5     causes strings to be unmarshaled as ASN.1 IA5String values
        * 	numeric causes strings to be unmarshaled as ASN.1 NumericString values
        * 	utf8    causes strings to be unmarshaled as ASN.1 UTF8String values
        * 
        * If the type of the first field of a structure is RawContent then the raw
        * ASN1 contents of the struct will be stored in it.
        * 
        * If the name of a slice type ends with "SET" then it's treated as if
        * the "set" tag was set on it. This results in interpreting the type as a
        * SET OF x rather than a SEQUENCE OF x. This can be used with nested slices
        * where a struct tag cannot be given.
        * 
        * Other ASN.1 types are not supported; if it encounters them,
        * Unmarshal returns a parse error.
        * @see https://pkg.go.dev/encoding/asn1/#Unmarshal
    **/
    static public inline function unmarshal(_b:go.Slice<go.GoUInt8>, _val:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.encoding.asn1.Asn1_unmarshal.unmarshal(_b, _val);
    /**
        * UnmarshalWithParams allows field parameters to be specified for the
        * top-level element. The form of the params is the same as the field tags.
        * @see https://pkg.go.dev/encoding/asn1/#UnmarshalWithParams
    **/
    static public inline function unmarshalWithParams(_b:go.Slice<go.GoUInt8>, _val:go.AnyInterface, _params:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.encoding.asn1.Asn1_unmarshalwithparams.unmarshalWithParams(_b, _val, _params);
    /**
        * Marshal returns the ASN.1 encoding of val.
        * 
        * In addition to the struct tags recognised by Unmarshal, the following can be
        * used:
        * 
        * 	ia5:         causes strings to be marshaled as ASN.1, IA5String values
        * 	omitempty:   causes empty slices to be skipped
        * 	printable:   causes strings to be marshaled as ASN.1, PrintableString values
        * 	utf8:        causes strings to be marshaled as ASN.1, UTF8String values
        * 	utc:         causes time.Time to be marshaled as ASN.1, UTCTime values
        * 	generalized: causes time.Time to be marshaled as ASN.1, GeneralizedTime values
        * @see https://pkg.go.dev/encoding/asn1/#Marshal
    **/
    static public inline function marshal(_val:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.encoding.asn1.Asn1_marshal.marshal(_val);
    /**
        * MarshalWithParams allows field parameters to be specified for the
        * top-level element. The form of the params is the same as the field tags.
        * @see https://pkg.go.dev/encoding/asn1/#MarshalWithParams
    **/
    static public inline function marshalWithParams(_val:go.AnyInterface, _params:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.encoding.asn1.Asn1_marshalwithparams.marshalWithParams(_val, _params);
}
