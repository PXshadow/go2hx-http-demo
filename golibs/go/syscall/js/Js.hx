package go.syscall.js;
/**
    
    
    
**/
var typeUndefined : Type_ = 0i64;
/**
    
    
    
**/
var typeNull : Type_ = 1i64;
/**
    
    
    
**/
var typeBoolean : Type_ = 2i64;
/**
    
    
    
**/
var typeNumber : Type_ = 3i64;
/**
    
    
    
**/
var typeString : Type_ = 4i64;
/**
    
    
    
**/
var typeSymbol : Type_ = 5i64;
/**
    
    
    
**/
var typeObject : Type_ = 6i64;
/**
    
    
    
**/
var typeFunction : Type_ = 7i64;
/**
    * Func is a wrapped Go function to be called by JavaScript.
    
    
    * @see https://pkg.go.dev/syscall/js/#Func
**/
@:eager typedef Func = go._internal.syscall.js.Js_func.Func;
/**
    * Value represents a JavaScript value. The zero value is the JavaScript value "undefined".
    * Values can be checked for equality with the Equal method.
    
    
    * @see https://pkg.go.dev/syscall/js/#Value
**/
@:eager typedef Value = go._internal.syscall.js.Js_value.Value;
/**
    * Error wraps a JavaScript error.
    
    
    * @see https://pkg.go.dev/syscall/js/#Error
**/
@:eager typedef Error = go._internal.syscall.js.Js_error.Error;
/**
    * A ValueError occurs when a Value method is invoked on
    * a Value that does not support it. Such cases are documented
    * in the description of each method.
    
    
    * @see https://pkg.go.dev/syscall/js/#ValueError
**/
@:eager typedef ValueError = go._internal.syscall.js.Js_valueerror.ValueError;
/**
    * Type represents the JavaScript type of a Value.
    * @see https://pkg.go.dev/syscall/js/#Type_
**/
@:eager typedef Type_ = go._internal.syscall.js.Js_type_.Type_;
@:eager typedef Func_asInterface = go._internal.syscall.js.Js_func_asinterface.Func_asInterface;
@:eager typedef FuncPointer = go._internal.syscall.js.Js_funcpointer.FuncPointer;
@:eager typedef Value_asInterface = go._internal.syscall.js.Js_value_asinterface.Value_asInterface;
@:eager typedef ValuePointer = go._internal.syscall.js.Js_valuepointer.ValuePointer;
@:eager typedef Error_asInterface = go._internal.syscall.js.Js_error_asinterface.Error_asInterface;
@:eager typedef ErrorPointer = go._internal.syscall.js.Js_errorpointer.ErrorPointer;
@:eager typedef ValueError_asInterface = go._internal.syscall.js.Js_valueerror_asinterface.ValueError_asInterface;
@:eager typedef ValueErrorPointer = go._internal.syscall.js.Js_valueerrorpointer.ValueErrorPointer;
@:eager typedef Type__asInterface = go._internal.syscall.js.Js_type__asinterface.Type__asInterface;
@:eager typedef Type_Pointer = go._internal.syscall.js.Js_type_pointer.Type_Pointer;
@:eager typedef FuncPointer_asInterface = go._internal.syscall.js.Js_funcpointer_asinterface.FuncPointer_asInterface;
@:eager typedef FuncPointerPointer = go._internal.syscall.js.Js_funcpointerpointer.FuncPointerPointer;
@:eager typedef ValuePointer_asInterface = go._internal.syscall.js.Js_valuepointer_asinterface.ValuePointer_asInterface;
@:eager typedef ValuePointerPointer = go._internal.syscall.js.Js_valuepointerpointer.ValuePointerPointer;
@:eager typedef ErrorPointer_asInterface = go._internal.syscall.js.Js_errorpointer_asinterface.ErrorPointer_asInterface;
@:eager typedef ErrorPointerPointer = go._internal.syscall.js.Js_errorpointerpointer.ErrorPointerPointer;
@:eager typedef ValueErrorPointer_asInterface = go._internal.syscall.js.Js_valueerrorpointer_asinterface.ValueErrorPointer_asInterface;
@:eager typedef ValueErrorPointerPointer = go._internal.syscall.js.Js_valueerrorpointerpointer.ValueErrorPointerPointer;
@:eager typedef Type_Pointer_asInterface = go._internal.syscall.js.Js_type_pointer_asinterface.Type_Pointer_asInterface;
@:eager typedef Type_PointerPointer = go._internal.syscall.js.Js_type_pointerpointer.Type_PointerPointer;
/**
    * Package js gives access to the WebAssembly host environment when using the js/wasm architecture.
    * Its API is based on JavaScript semantics.
    * 
    * This package is EXPERIMENTAL. Its current scope is only to allow tests to run, but not yet to provide a
    * comprehensive API for users. It is exempt from the Go compatibility promise.
**/
class Js {
    /**
        * FuncOf returns a function to be used by JavaScript.
        * 
        * The Go function fn is called with the value of JavaScript's "this" keyword and the
        * arguments of the invocation. The return value of the invocation is
        * the result of the Go function mapped back to JavaScript according to ValueOf.
        * 
        * Invoking the wrapped Go function from JavaScript will
        * pause the event loop and spawn a new goroutine.
        * Other wrapped functions which are triggered during a call from Go to JavaScript
        * get executed on the same goroutine.
        * 
        * As a consequence, if one wrapped function blocks, JavaScript's event loop
        * is blocked until that function returns. Hence, calling any async JavaScript
        * API, which requires the event loop, like fetch (http.Client), will cause an
        * immediate deadlock. Therefore a blocking function should explicitly start a
        * new goroutine.
        * 
        * Func.Release must be called to free up resources when the function will not be invoked any more.
        * @see https://pkg.go.dev/syscall/js/#FuncOf
    **/
    static public inline function funcOf(_fn:(Value, go.Slice<go._internal.syscall.js.Js_value.Value>) -> go.AnyInterface):go._internal.syscall.js.Js_func.Func return go._internal.syscall.js.Js_funcof.funcOf(_fn);
    /**
        * Undefined returns the JavaScript value "undefined".
        * @see https://pkg.go.dev/syscall/js/#Undefined
    **/
    static public inline function undefined():go._internal.syscall.js.Js_value.Value return go._internal.syscall.js.Js_undefined.undefined();
    /**
        * Null returns the JavaScript value "null".
        * @see https://pkg.go.dev/syscall/js/#Null_
    **/
    static public inline function null_():go._internal.syscall.js.Js_value.Value return go._internal.syscall.js.Js_null_.null_();
    /**
        * Global returns the JavaScript global object, usually "window" or "global".
        * @see https://pkg.go.dev/syscall/js/#Global
    **/
    static public inline function global():go._internal.syscall.js.Js_value.Value return go._internal.syscall.js.Js_global.global();
    /**
        * ValueOf returns x as a JavaScript value:
        * 
        * 	| Go                     | JavaScript             |
        * 	| ---------------------- | ---------------------- |
        * 	| js.Value               | [its value]            |
        * 	| js.Func                | function               |
        * 	| nil                    | null                   |
        * 	| bool                   | boolean                |
        * 	| integers and floats    | number                 |
        * 	| string                 | string                 |
        * 	| []interface{}          | new array              |
        * 	| map[string]interface{} | new object             |
        * 
        * Panics if x is not one of the expected types.
        * @see https://pkg.go.dev/syscall/js/#ValueOf
    **/
    static public inline function valueOf(_x:go.AnyInterface):go._internal.syscall.js.Js_value.Value return go._internal.syscall.js.Js_valueof.valueOf(_x);
    /**
        * CopyBytesToGo copies bytes from src to dst.
        * It panics if src is not a Uint8Array or Uint8ClampedArray.
        * It returns the number of bytes copied, which will be the minimum of the lengths of src and dst.
        * @see https://pkg.go.dev/syscall/js/#CopyBytesToGo
    **/
    static public inline function copyBytesToGo(_dst:go.Slice<go.GoUInt8>, _src:Value):go.GoInt return go._internal.syscall.js.Js_copybytestogo.copyBytesToGo(_dst, _src);
    /**
        * CopyBytesToJS copies bytes from src to dst.
        * It panics if dst is not a Uint8Array or Uint8ClampedArray.
        * It returns the number of bytes copied, which will be the minimum of the lengths of src and dst.
        * @see https://pkg.go.dev/syscall/js/#CopyBytesToJS
    **/
    static public inline function copyBytesToJS(_dst:Value, _src:go.Slice<go.GoUInt8>):go.GoInt return go._internal.syscall.js.Js_copybytestojs.copyBytesToJS(_dst, _src);
}
