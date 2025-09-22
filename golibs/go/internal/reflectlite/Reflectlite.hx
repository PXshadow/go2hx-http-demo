package go.internal.reflectlite;
/**
    
    
    
**/
var ptr : go._internal.internal.abi.Abi_kind.Kind = 22i64;
/**
    * Import-and-export these constants as necessary
    
    
**/
var interface_ : go._internal.internal.abi.Abi_kind.Kind = 20i64;
/**
    
    
    
**/
var slice : go._internal.internal.abi.Abi_kind.Kind = 23i64;
/**
    
    
    
**/
var string : go._internal.internal.abi.Abi_kind.Kind = 24i64;
/**
    
    
    
**/
var struct_ : go._internal.internal.abi.Abi_kind.Kind = 25i64;
@:eager typedef Type_ = go._internal.internal.reflectlite.Reflectlite_type_.Type_;
@:eager typedef Value = go._internal.internal.reflectlite.Reflectlite_value.Value;
/**
    * A ValueError occurs when a Value method is invoked on
    * a Value that does not support it. Such cases are documented
    * in the description of each method.
    
    
    * @see https://pkg.go.dev/internal/reflectlite/#ValueError
**/
@:eager typedef ValueError = go._internal.internal.reflectlite.Reflectlite_valueerror.ValueError;
/**
    * A Kind represents the specific kind of type that a Type represents.
    * The zero Kind is not a valid kind.
    * @see https://pkg.go.dev/internal/reflectlite/#Kind
**/
@:eager typedef Kind = go._internal.internal.reflectlite.Reflectlite_kind.Kind;
@:eager typedef Type__asInterface = go._internal.internal.reflectlite.Reflectlite_type__asinterface.Type__asInterface;
@:eager typedef Type_Pointer = go._internal.internal.reflectlite.Reflectlite_type_pointer.Type_Pointer;
@:eager typedef Value_asInterface = go._internal.internal.reflectlite.Reflectlite_value_asinterface.Value_asInterface;
@:eager typedef ValuePointer = go._internal.internal.reflectlite.Reflectlite_valuepointer.ValuePointer;
@:eager typedef ValueError_asInterface = go._internal.internal.reflectlite.Reflectlite_valueerror_asinterface.ValueError_asInterface;
@:eager typedef ValueErrorPointer = go._internal.internal.reflectlite.Reflectlite_valueerrorpointer.ValueErrorPointer;
@:eager typedef Kind_asInterface = go._internal.internal.reflectlite.Reflectlite_kind_asinterface.Kind_asInterface;
@:eager typedef KindPointer = go._internal.internal.reflectlite.Reflectlite_kindpointer.KindPointer;
@:eager typedef Type_Pointer_asInterface = go._internal.internal.reflectlite.Reflectlite_type_pointer_asinterface.Type_Pointer_asInterface;
@:eager typedef Type_PointerPointer = go._internal.internal.reflectlite.Reflectlite_type_pointerpointer.Type_PointerPointer;
@:eager typedef ValuePointer_asInterface = go._internal.internal.reflectlite.Reflectlite_valuepointer_asinterface.ValuePointer_asInterface;
@:eager typedef ValuePointerPointer = go._internal.internal.reflectlite.Reflectlite_valuepointerpointer.ValuePointerPointer;
@:eager typedef ValueErrorPointer_asInterface = go._internal.internal.reflectlite.Reflectlite_valueerrorpointer_asinterface.ValueErrorPointer_asInterface;
@:eager typedef ValueErrorPointerPointer = go._internal.internal.reflectlite.Reflectlite_valueerrorpointerpointer.ValueErrorPointerPointer;
@:eager typedef KindPointer_asInterface = go._internal.internal.reflectlite.Reflectlite_kindpointer_asinterface.KindPointer_asInterface;
@:eager typedef KindPointerPointer = go._internal.internal.reflectlite.Reflectlite_kindpointerpointer.KindPointerPointer;
/**
    * Package reflectlite implements lightweight version of reflect, not using
    * any package except for "runtime", "unsafe", and "internal/abi"
**/
class Reflectlite {
    /**
        * Swapper returns a function that swaps the elements in the provided
        * slice.
        * 
        * Swapper panics if the provided interface is not a slice.
        * @see https://pkg.go.dev/internal/reflectlite/#Swapper
    **/
    static public inline function swapper(_slice:go.AnyInterface):(go.GoInt, go.GoInt) -> Void return go._internal.internal.reflectlite.Reflectlite_swapper.swapper(_slice);
    /**
        * TypeOf returns the reflection Type that represents the dynamic type of i.
        * If i is a nil interface value, TypeOf returns nil.
        * @see https://pkg.go.dev/internal/reflectlite/#TypeOf
    **/
    static public inline function typeOf(_i:go.AnyInterface):go._internal.internal.reflectlite.Reflectlite_type_.Type_ return go._internal.internal.reflectlite.Reflectlite_typeof.typeOf(_i);
    /**
        * ValueOf returns a new Value initialized to the concrete value
        * stored in the interface i. ValueOf(nil) returns the zero Value.
        * @see https://pkg.go.dev/internal/reflectlite/#ValueOf
    **/
    static public inline function valueOf(_i:go.AnyInterface):go._internal.internal.reflectlite.Reflectlite_value.Value return go._internal.internal.reflectlite.Reflectlite_valueof.valueOf(_i);
}
