package text.secure.bidirule;
/**
    * ErrInvalid indicates a label is invalid according to the Bidi Rule.
    
    
**/
var errInvalid(get, set) : go.Error;
private function get_errInvalid():go.Error return _internal.golangdotorg.x.text.secure.bidirule.Bidirule_errinvalid.errInvalid;
private function set_errInvalid(v:go.Error):go.Error {
    _internal.golangdotorg.x.text.secure.bidirule.Bidirule_errinvalid.errInvalid = v;
    return v;
}
/**
    * Transformer implements transform.Transform.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/secure/bidirule/#Transformer
**/
@:eager typedef Transformer = _internal.golangdotorg.x.text.secure.bidirule.Bidirule_transformer.Transformer;
@:eager typedef Transformer_asInterface = _internal.golangdotorg.x.text.secure.bidirule.Bidirule_transformer_asinterface.Transformer_asInterface;
@:eager typedef TransformerPointer = _internal.golangdotorg.x.text.secure.bidirule.Bidirule_transformerpointer.TransformerPointer;
@:eager typedef TransformerPointer_asInterface = _internal.golangdotorg.x.text.secure.bidirule.Bidirule_transformerpointer_asinterface.TransformerPointer_asInterface;
@:eager typedef TransformerPointerPointer = _internal.golangdotorg.x.text.secure.bidirule.Bidirule_transformerpointerpointer.TransformerPointerPointer;
/**
    * Package bidirule implements the Bidi Rule defined by RFC 5893.
    * 
    * This package is under development. The API may change without notice and
    * without preserving backward compatibility.
**/
class Bidirule {
    /**
        * Direction reports the direction of the given label as defined by RFC 5893.
        * The Bidi Rule does not have to be applied to labels of the category
        * LeftToRight.
        * @see https://pkg.go.dev/angdotorg/x/text/secure/bidirule/#Direction
    **/
    static public inline function direction(_b:go.Slice<go.GoUInt8>):_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction return _internal.golangdotorg.x.text.secure.bidirule.Bidirule_direction.direction(_b);
    /**
        * DirectionString reports the direction of the given label as defined by RFC
        * 5893. The Bidi Rule does not have to be applied to labels of the category
        * LeftToRight.
        * @see https://pkg.go.dev/angdotorg/x/text/secure/bidirule/#DirectionString
    **/
    static public inline function directionString(_s:go.GoString):_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction return _internal.golangdotorg.x.text.secure.bidirule.Bidirule_directionstring.directionString(_s);
    /**
        * Valid reports whether b conforms to the BiDi rule.
        * @see https://pkg.go.dev/angdotorg/x/text/secure/bidirule/#Valid
    **/
    static public inline function valid(_b:go.Slice<go.GoUInt8>):Bool return _internal.golangdotorg.x.text.secure.bidirule.Bidirule_valid.valid(_b);
    /**
        * ValidString reports whether s conforms to the BiDi rule.
        * @see https://pkg.go.dev/angdotorg/x/text/secure/bidirule/#ValidString
    **/
    static public inline function validString(_s:go.GoString):Bool return _internal.golangdotorg.x.text.secure.bidirule.Bidirule_validstring.validString(_s);
    /**
        * New returns a Transformer that verifies that input adheres to the Bidi Rule.
        * @see https://pkg.go.dev/angdotorg/x/text/secure/bidirule/#New_
    **/
    static public inline function new_():go.Ref<_internal.golangdotorg.x.text.secure.bidirule.Bidirule_transformer.Transformer> return _internal.golangdotorg.x.text.secure.bidirule.Bidirule_new_.new_();
}
