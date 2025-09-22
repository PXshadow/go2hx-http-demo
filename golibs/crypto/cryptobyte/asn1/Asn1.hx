package crypto.cryptobyte.asn1;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var bOOLEAN : Tag = 1i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var iNTEGER : Tag = 2i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var bIT_STRING : Tag = 3i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var oCTET_STRING : Tag = 4i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var nULL : Tag = 5i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var oBJECT_IDENTIFIER : Tag = 6i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var eNUM : Tag = 10i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var uTF8String : Tag = 12i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var sEQUENCE : Tag = 48i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var sET : Tag = 49i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var printableString : Tag = 19i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var t61String : Tag = 20i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var iA5String : Tag = 22i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var uTCTime : Tag = 23i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var generalizedTime : Tag = 24i64;
/**
    * The following is a list of standard tag and class combinations.
    
    
**/
var generalString : Tag = 27i64;
/**
    * Tag represents an ASN.1 identifier octet, consisting of a tag number
    * (indicating a type) and class (such as context-specific or constructed).
    * 
    * Methods in the cryptobyte package only support the low-tag-number form, i.e.
    * a single identifier octet with bits 7-8 encoding the class and bits 1-6
    * encoding the tag number.
    * @see https://pkg.go.dev/angdotorg/x/crypto/cryptobyte/asn1/#Tag
**/
@:eager typedef Tag = _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag;
@:eager typedef Tag_asInterface = _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag_asinterface.Tag_asInterface;
@:eager typedef TagPointer = _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tagpointer.TagPointer;
@:eager typedef TagPointer_asInterface = _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tagpointer_asinterface.TagPointer_asInterface;
@:eager typedef TagPointerPointer = _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tagpointerpointer.TagPointerPointer;
/**
    * Package asn1 contains supporting types for parsing and building ASN.1
    * messages with the cryptobyte package.
**/
class Asn1 {

}
