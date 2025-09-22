package go.internal.unsafeheader;
/**
    * Slice is the runtime representation of a slice.
    * It cannot be used safely or portably and its representation may
    * change in a later release.
    * 
    * Unlike reflect.SliceHeader, its Data field is sufficient to guarantee the
    * data it references will not be garbage collected.
    
    
    * @see https://pkg.go.dev/internal/unsafeheader/#Slice_
**/
@:eager typedef Slice_ = go._internal.internal.unsafeheader.Unsafeheader_slice_.Slice_;
/**
    * String is the runtime representation of a string.
    * It cannot be used safely or portably and its representation may
    * change in a later release.
    * 
    * Unlike reflect.StringHeader, its Data field is sufficient to guarantee the
    * data it references will not be garbage collected.
    
    
    * @see https://pkg.go.dev/internal/unsafeheader/#String_
**/
@:eager typedef String_ = go._internal.internal.unsafeheader.Unsafeheader_string_.String_;
@:eager typedef Slice__asInterface = go._internal.internal.unsafeheader.Unsafeheader_slice__asinterface.Slice__asInterface;
@:eager typedef Slice_Pointer = go._internal.internal.unsafeheader.Unsafeheader_slice_pointer.Slice_Pointer;
@:eager typedef String__asInterface = go._internal.internal.unsafeheader.Unsafeheader_string__asinterface.String__asInterface;
@:eager typedef String_Pointer = go._internal.internal.unsafeheader.Unsafeheader_string_pointer.String_Pointer;
@:eager typedef Slice_Pointer_asInterface = go._internal.internal.unsafeheader.Unsafeheader_slice_pointer_asinterface.Slice_Pointer_asInterface;
@:eager typedef Slice_PointerPointer = go._internal.internal.unsafeheader.Unsafeheader_slice_pointerpointer.Slice_PointerPointer;
@:eager typedef String_Pointer_asInterface = go._internal.internal.unsafeheader.Unsafeheader_string_pointer_asinterface.String_Pointer_asInterface;
@:eager typedef String_PointerPointer = go._internal.internal.unsafeheader.Unsafeheader_string_pointerpointer.String_PointerPointer;
/**
    * Package unsafeheader contains header declarations for the Go runtime's slice
    * and string implementations.
    * 
    * This package allows packages that cannot import "reflect" to use types that
    * are tested to be equivalent to reflect.SliceHeader and reflect.StringHeader.
**/
class Unsafeheader {

}
