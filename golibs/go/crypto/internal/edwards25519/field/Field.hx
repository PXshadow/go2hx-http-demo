package go.crypto.internal.edwards25519.field;
/**
    * Element represents an element of the field GF(2^255-19). Note that this
    * is not a cryptographically secure group, and should only be used to interact
    * with edwards25519.Point coordinates.
    * 
    * This type works similarly to math/big.Int, and all arguments and receivers
    * are allowed to alias.
    * 
    * The zero value is a valid zero element.
    
    
    * @see https://pkg.go.dev/crypto/internal/edwards25519/field/#Element
**/
@:eager typedef Element = go._internal.crypto.internal.edwards25519.field.Field_element.Element;
@:eager typedef Element_asInterface = go._internal.crypto.internal.edwards25519.field.Field_element_asinterface.Element_asInterface;
@:eager typedef ElementPointer = go._internal.crypto.internal.edwards25519.field.Field_elementpointer.ElementPointer;
@:eager typedef ElementPointer_asInterface = go._internal.crypto.internal.edwards25519.field.Field_elementpointer_asinterface.ElementPointer_asInterface;
@:eager typedef ElementPointerPointer = go._internal.crypto.internal.edwards25519.field.Field_elementpointerpointer.ElementPointerPointer;
/**
    * Package field implements fast arithmetic modulo 2^255-19.
**/
class Field {

}
