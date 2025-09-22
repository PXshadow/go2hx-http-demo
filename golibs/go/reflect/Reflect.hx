package go.reflect;
/**
    
    
    
**/
var invalid : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var bool_ : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var int_ : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var int8 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var int16 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var int32 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var int64 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var uint : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var uint8 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var uint16 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var uint32 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var uint64 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var uintptr : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var float32 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var float64 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var complex64 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var complex128 : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var array : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var chan : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var func : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var interface_ : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var map_ : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var pointer : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var slice : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var string : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var struct_ : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    
**/
var unsafePointer : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    * Ptr is the old name for the Pointer kind.
    
    
**/
var ptr : Kind = ((0 : go.GoUInt) : go._internal.reflect.Reflect_kind.Kind);
/**
    
    
    * <-chan
**/
var recvDir : ChanDir = ((0 : go.GoInt) : go._internal.reflect.Reflect_chandir.ChanDir);
/**
    
    
    * chan<-
**/
var sendDir : ChanDir = ((0 : go.GoInt) : go._internal.reflect.Reflect_chandir.ChanDir);
/**
    
    
    * chan
**/
var bothDir : ChanDir = ((0 : go.GoInt) : go._internal.reflect.Reflect_chandir.ChanDir);
/**
    
    
    * case Chan <- Send
**/
var selectSend : SelectDir = ((0 : go.GoInt) : go._internal.reflect.Reflect_selectdir.SelectDir);
/**
    
    
    * case <-Chan:
**/
var selectRecv : SelectDir = ((0 : go.GoInt) : go._internal.reflect.Reflect_selectdir.SelectDir);
/**
    
    
    * default
**/
var selectDefault : SelectDir = ((0 : go.GoInt) : go._internal.reflect.Reflect_selectdir.SelectDir);
/**
    * Type is the representation of a Go type.
    * 
    * Not all methods apply to all kinds of types. Restrictions,
    * if any, are noted in the documentation for each method.
    * Use the Kind method to find out the kind of type before
    * calling kind-specific methods. Calling a method
    * inappropriate to the kind of type causes a run-time panic.
    * 
    * Type values are comparable, such as with the == operator,
    * so they can be used as map keys.
    * Two Type values are equal if they represent identical types.
    
    
    * @see https://pkg.go.dev/reflect/#Type_
**/
@:eager typedef Type_ = go._internal.reflect.Reflect_type_.Type_;
/**
    * Method represents a single method.
    
    
    * @see https://pkg.go.dev/reflect/#Method
**/
@:eager typedef Method = go._internal.reflect.Reflect_method.Method;
/**
    * A StructField describes a single field in a struct.
    
    
    * @see https://pkg.go.dev/reflect/#StructField
**/
@:eager typedef StructField = go._internal.reflect.Reflect_structfield.StructField;
/**
    * Value is the reflection interface to a Go value.
    * 
    * Not all methods apply to all kinds of values. Restrictions,
    * if any, are noted in the documentation for each method.
    * Use the Kind method to find out the kind of value before
    * calling kind-specific methods. Calling a method
    * inappropriate to the kind of type causes a run time panic.
    * 
    * The zero Value represents no value.
    * Its IsValid method returns false, its Kind method returns Invalid,
    * its String method returns "<invalid Value>", and all other methods panic.
    * Most functions and methods never return an invalid value.
    * If one does, its documentation states the conditions explicitly.
    * 
    * A Value can be used concurrently by multiple goroutines provided that
    * the underlying Go value can be used concurrently for the equivalent
    * direct operations.
    * 
    * To compare two Values, compare the results of the Interface method.
    * Using == on two Values does not compare the underlying values
    * they represent.
    
    
    * @see https://pkg.go.dev/reflect/#Value
**/
@:eager typedef Value = go._internal.reflect.Reflect_value.Value;
/**
    * A ValueError occurs when a Value method is invoked on
    * a Value that does not support it. Such cases are documented
    * in the description of each method.
    
    
    * @see https://pkg.go.dev/reflect/#ValueError
**/
@:eager typedef ValueError = go._internal.reflect.Reflect_valueerror.ValueError;
/**
    * A MapIter is an iterator for ranging over a map.
    * See Value.MapRange.
    
    
    * @see https://pkg.go.dev/reflect/#MapIter
**/
@:eager typedef MapIter = go._internal.reflect.Reflect_mapiter.MapIter;
/**
    * StringHeader is the runtime representation of a string.
    * It cannot be used safely or portably and its representation may
    * change in a later release.
    * Moreover, the Data field is not sufficient to guarantee the data
    * it references will not be garbage collected, so programs must keep
    * a separate, correctly typed pointer to the underlying data.
    * 
    * Deprecated: Use unsafe.String or unsafe.StringData instead.
    
    
    * @see https://pkg.go.dev/reflect/#StringHeader
**/
@:eager typedef StringHeader = go._internal.reflect.Reflect_stringheader.StringHeader;
/**
    * SliceHeader is the runtime representation of a slice.
    * It cannot be used safely or portably and its representation may
    * change in a later release.
    * Moreover, the Data field is not sufficient to guarantee the data
    * it references will not be garbage collected, so programs must keep
    * a separate, correctly typed pointer to the underlying data.
    * 
    * Deprecated: Use unsafe.Slice or unsafe.SliceData instead.
    
    
    * @see https://pkg.go.dev/reflect/#SliceHeader
**/
@:eager typedef SliceHeader = go._internal.reflect.Reflect_sliceheader.SliceHeader;
/**
    * A SelectCase describes a single case in a select operation.
    * The kind of case depends on Dir, the communication direction.
    * 
    * If Dir is SelectDefault, the case represents a default case.
    * Chan and Send must be zero Values.
    * 
    * If Dir is SelectSend, the case represents a send operation.
    * Normally Chan's underlying value must be a channel, and Send's underlying value must be
    * assignable to the channel's element type. As a special case, if Chan is a zero Value,
    * then the case is ignored, and the field Send will also be ignored and may be either zero
    * or non-zero.
    * 
    * If Dir is SelectRecv, the case represents a receive operation.
    * Normally Chan's underlying value must be a channel and Send must be a zero Value.
    * If Chan is a zero Value, then the case is ignored, but Send must still be a zero Value.
    * When a receive operation is selected, the received Value is returned by Select.
    
    
    * @see https://pkg.go.dev/reflect/#SelectCase
**/
@:eager typedef SelectCase = go._internal.reflect.Reflect_selectcase.SelectCase;
/**
    * A Kind represents the specific kind of type that a Type represents.
    * The zero Kind is not a valid kind.
    * @see https://pkg.go.dev/reflect/#Kind
**/
@:eager typedef Kind = go._internal.reflect.Reflect_kind.Kind;
/**
    * ChanDir represents a channel type's direction.
    * @see https://pkg.go.dev/reflect/#ChanDir
**/
@:eager typedef ChanDir = go._internal.reflect.Reflect_chandir.ChanDir;
/**
    * A StructTag is the tag string in a struct field.
    * 
    * By convention, tag strings are a concatenation of
    * optionally space-separated key:"value" pairs.
    * Each key is a non-empty string consisting of non-control
    * characters other than space (U+0020 ' '), quote (U+0022 '"'),
    * and colon (U+003A ':').  Each value is quoted using U+0022 '"'
    * characters and Go string literal syntax.
    * @see https://pkg.go.dev/reflect/#StructTag
**/
@:eager typedef StructTag = go._internal.reflect.Reflect_structtag.StructTag;
/**
    * A SelectDir describes the communication direction of a select case.
    * @see https://pkg.go.dev/reflect/#SelectDir
**/
@:eager typedef SelectDir = go._internal.reflect.Reflect_selectdir.SelectDir;
@:eager typedef Method_asInterface = go._internal.reflect.Reflect_method_asinterface.Method_asInterface;
@:eager typedef MethodPointer = go._internal.reflect.Reflect_methodpointer.MethodPointer;
@:eager typedef StructField_asInterface = go._internal.reflect.Reflect_structfield_asinterface.StructField_asInterface;
@:eager typedef StructFieldPointer = go._internal.reflect.Reflect_structfieldpointer.StructFieldPointer;
@:eager typedef Value_asInterface = go._internal.reflect.Reflect_value_asinterface.Value_asInterface;
@:eager typedef ValuePointer = go._internal.reflect.Reflect_valuepointer.ValuePointer;
@:eager typedef ValueError_asInterface = go._internal.reflect.Reflect_valueerror_asinterface.ValueError_asInterface;
@:eager typedef ValueErrorPointer = go._internal.reflect.Reflect_valueerrorpointer.ValueErrorPointer;
@:eager typedef MapIter_asInterface = go._internal.reflect.Reflect_mapiter_asinterface.MapIter_asInterface;
@:eager typedef MapIterPointer = go._internal.reflect.Reflect_mapiterpointer.MapIterPointer;
@:eager typedef StringHeader_asInterface = go._internal.reflect.Reflect_stringheader_asinterface.StringHeader_asInterface;
@:eager typedef StringHeaderPointer = go._internal.reflect.Reflect_stringheaderpointer.StringHeaderPointer;
@:eager typedef SliceHeader_asInterface = go._internal.reflect.Reflect_sliceheader_asinterface.SliceHeader_asInterface;
@:eager typedef SliceHeaderPointer = go._internal.reflect.Reflect_sliceheaderpointer.SliceHeaderPointer;
@:eager typedef SelectCase_asInterface = go._internal.reflect.Reflect_selectcase_asinterface.SelectCase_asInterface;
@:eager typedef SelectCasePointer = go._internal.reflect.Reflect_selectcasepointer.SelectCasePointer;
@:eager typedef Kind_asInterface = go._internal.reflect.Reflect_kind_asinterface.Kind_asInterface;
@:eager typedef KindPointer = go._internal.reflect.Reflect_kindpointer.KindPointer;
@:eager typedef ChanDir_asInterface = go._internal.reflect.Reflect_chandir_asinterface.ChanDir_asInterface;
@:eager typedef ChanDirPointer = go._internal.reflect.Reflect_chandirpointer.ChanDirPointer;
@:eager typedef StructTag_asInterface = go._internal.reflect.Reflect_structtag_asinterface.StructTag_asInterface;
@:eager typedef StructTagPointer = go._internal.reflect.Reflect_structtagpointer.StructTagPointer;
@:eager typedef SelectDir_asInterface = go._internal.reflect.Reflect_selectdir_asinterface.SelectDir_asInterface;
@:eager typedef SelectDirPointer = go._internal.reflect.Reflect_selectdirpointer.SelectDirPointer;
@:eager typedef MethodPointer_asInterface = go._internal.reflect.Reflect_methodpointer_asinterface.MethodPointer_asInterface;
@:eager typedef MethodPointerPointer = go._internal.reflect.Reflect_methodpointerpointer.MethodPointerPointer;
@:eager typedef StructFieldPointer_asInterface = go._internal.reflect.Reflect_structfieldpointer_asinterface.StructFieldPointer_asInterface;
@:eager typedef StructFieldPointerPointer = go._internal.reflect.Reflect_structfieldpointerpointer.StructFieldPointerPointer;
@:eager typedef ValuePointer_asInterface = go._internal.reflect.Reflect_valuepointer_asinterface.ValuePointer_asInterface;
@:eager typedef ValuePointerPointer = go._internal.reflect.Reflect_valuepointerpointer.ValuePointerPointer;
@:eager typedef ValueErrorPointer_asInterface = go._internal.reflect.Reflect_valueerrorpointer_asinterface.ValueErrorPointer_asInterface;
@:eager typedef ValueErrorPointerPointer = go._internal.reflect.Reflect_valueerrorpointerpointer.ValueErrorPointerPointer;
@:eager typedef MapIterPointer_asInterface = go._internal.reflect.Reflect_mapiterpointer_asinterface.MapIterPointer_asInterface;
@:eager typedef MapIterPointerPointer = go._internal.reflect.Reflect_mapiterpointerpointer.MapIterPointerPointer;
@:eager typedef StringHeaderPointer_asInterface = go._internal.reflect.Reflect_stringheaderpointer_asinterface.StringHeaderPointer_asInterface;
@:eager typedef StringHeaderPointerPointer = go._internal.reflect.Reflect_stringheaderpointerpointer.StringHeaderPointerPointer;
@:eager typedef SliceHeaderPointer_asInterface = go._internal.reflect.Reflect_sliceheaderpointer_asinterface.SliceHeaderPointer_asInterface;
@:eager typedef SliceHeaderPointerPointer = go._internal.reflect.Reflect_sliceheaderpointerpointer.SliceHeaderPointerPointer;
@:eager typedef SelectCasePointer_asInterface = go._internal.reflect.Reflect_selectcasepointer_asinterface.SelectCasePointer_asInterface;
@:eager typedef SelectCasePointerPointer = go._internal.reflect.Reflect_selectcasepointerpointer.SelectCasePointerPointer;
@:eager typedef KindPointer_asInterface = go._internal.reflect.Reflect_kindpointer_asinterface.KindPointer_asInterface;
@:eager typedef KindPointerPointer = go._internal.reflect.Reflect_kindpointerpointer.KindPointerPointer;
@:eager typedef ChanDirPointer_asInterface = go._internal.reflect.Reflect_chandirpointer_asinterface.ChanDirPointer_asInterface;
@:eager typedef ChanDirPointerPointer = go._internal.reflect.Reflect_chandirpointerpointer.ChanDirPointerPointer;
@:eager typedef StructTagPointer_asInterface = go._internal.reflect.Reflect_structtagpointer_asinterface.StructTagPointer_asInterface;
@:eager typedef StructTagPointerPointer = go._internal.reflect.Reflect_structtagpointerpointer.StructTagPointerPointer;
@:eager typedef SelectDirPointer_asInterface = go._internal.reflect.Reflect_selectdirpointer_asinterface.SelectDirPointer_asInterface;
@:eager typedef SelectDirPointerPointer = go._internal.reflect.Reflect_selectdirpointerpointer.SelectDirPointerPointer;
/**
    * Package reflect implements run-time reflection, allowing a program to
    * manipulate objects with arbitrary types. The typical use is to take a value
    * with static type interface{} and extract its dynamic type information by
    * calling TypeOf, which returns a Type.
    * 
    * A call to ValueOf returns a Value representing the run-time data.
    * Zero takes a Type and returns a Value representing a zero value
    * for that type.
    * 
    * See "The Laws of Reflection" for an introduction to reflection in Go:
    * https://golang.org/doc/articles/laws_of_reflection.html
**/
class Reflect {
    /**
        * DeepEqual reports whether x and y are “deeply equal,” defined as follows.
        * Two values of identical type are deeply equal if one of the following cases applies.
        * Values of distinct types are never deeply equal.
        * 
        * Array values are deeply equal when their corresponding elements are deeply equal.
        * 
        * Struct values are deeply equal if their corresponding fields,
        * both exported and unexported, are deeply equal.
        * 
        * Func values are deeply equal if both are nil; otherwise they are not deeply equal.
        * 
        * Interface values are deeply equal if they hold deeply equal concrete values.
        * 
        * Map values are deeply equal when all of the following are true:
        * they are both nil or both non-nil, they have the same length,
        * and either they are the same map object or their corresponding keys
        * (matched using Go equality) map to deeply equal values.
        * 
        * Pointer values are deeply equal if they are equal using Go's == operator
        * or if they point to deeply equal values.
        * 
        * Slice values are deeply equal when all of the following are true:
        * they are both nil or both non-nil, they have the same length,
        * and either they point to the same initial entry of the same underlying array
        * (that is, &x[0] == &y[0]) or their corresponding elements (up to length) are deeply equal.
        * Note that a non-nil empty slice and a nil slice (for example, []byte{} and []byte(nil))
        * are not deeply equal.
        * 
        * Other values - numbers, bools, strings, and channels - are deeply equal
        * if they are equal using Go's == operator.
        * 
        * In general DeepEqual is a recursive relaxation of Go's == operator.
        * However, this idea is impossible to implement without some inconsistency.
        * Specifically, it is possible for a value to be unequal to itself,
        * either because it is of func type (uncomparable in general)
        * or because it is a floating-point NaN value (not equal to itself in floating-point comparison),
        * or because it is an array, struct, or interface containing
        * such a value.
        * On the other hand, pointer values are always equal to themselves,
        * even if they point at or contain such problematic values,
        * because they compare equal using Go's == operator, and that
        * is a sufficient condition to be deeply equal, regardless of content.
        * DeepEqual has been defined so that the same short-cut applies
        * to slices and maps: if x and y are the same slice or the same map,
        * they are deeply equal regardless of content.
        * 
        * As DeepEqual traverses the data values it may find a cycle. The
        * second and subsequent times that DeepEqual compares two pointer
        * values that have been compared before, it treats the values as
        * equal rather than examining the values to which they point.
        * This ensures that DeepEqual terminates.
        * @see https://pkg.go.dev/reflect/#DeepEqual
    **/
    static public inline function deepEqual(_x:go.AnyInterface, _y:go.AnyInterface):Bool return go._internal.reflect.Reflect_deepequal.deepEqual(_x, _y);
    /**
        * MakeFunc returns a new function of the given Type
        * that wraps the function fn. When called, that new function
        * does the following:
        * 
        *   - converts its arguments to a slice of Values.
        *   - runs results := fn(args).
        *   - returns the results as a slice of Values, one per formal result.
        * 
        * The implementation fn can assume that the argument Value slice
        * has the number and type of arguments given by typ.
        * If typ describes a variadic function, the final Value is itself
        * a slice representing the variadic arguments, as in the
        * body of a variadic function. The result Value slice returned by fn
        * must have the number and type of results given by typ.
        * 
        * The Value.Call method allows the caller to invoke a typed function
        * in terms of Values; in contrast, MakeFunc allows the caller to implement
        * a typed function in terms of Values.
        * 
        * The Examples section of the documentation includes an illustration
        * of how to use MakeFunc to build a swap function for different types.
        * @see https://pkg.go.dev/reflect/#MakeFunc
    **/
    static public inline function makeFunc(_typ:Type_, _fn:go.Slice<go._internal.reflect.Reflect_value.Value> -> go.Slice<go._internal.reflect.Reflect_value.Value>):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_makefunc.makeFunc(_typ, _fn);
    /**
        * Swapper returns a function that swaps the elements in the provided
        * slice.
        * 
        * Swapper panics if the provided interface is not a slice.
        * @see https://pkg.go.dev/reflect/#Swapper
    **/
    static public inline function swapper(_slice:go.AnyInterface):(go.GoInt, go.GoInt) -> Void return go._internal.reflect.Reflect_swapper.swapper(_slice);
    /**
        * TypeOf returns the reflection Type that represents the dynamic type of i.
        * If i is a nil interface value, TypeOf returns nil.
        * @see https://pkg.go.dev/reflect/#TypeOf
    **/
    static public inline function typeOf(_i:go.AnyInterface):go._internal.reflect.Reflect_type_.Type_ return go._internal.reflect.Reflect_typeof.typeOf(_i);
    /**
        * PtrTo returns the pointer type with element t.
        * For example, if t represents type Foo, PtrTo(t) represents *Foo.
        * 
        * PtrTo is the old spelling of PointerTo.
        * The two functions behave identically.
        * @see https://pkg.go.dev/reflect/#PtrTo
    **/
    static public inline function ptrTo(_t:Type_):go._internal.reflect.Reflect_type_.Type_ return go._internal.reflect.Reflect_ptrto.ptrTo(_t);
    /**
        * PointerTo returns the pointer type with element t.
        * For example, if t represents type Foo, PointerTo(t) represents *Foo.
        * @see https://pkg.go.dev/reflect/#PointerTo
    **/
    static public inline function pointerTo(_t:Type_):go._internal.reflect.Reflect_type_.Type_ return go._internal.reflect.Reflect_pointerto.pointerTo(_t);
    /**
        * ChanOf returns the channel type with the given direction and element type.
        * For example, if t represents int, ChanOf(RecvDir, t) represents <-chan int.
        * 
        * The gc runtime imposes a limit of 64 kB on channel element types.
        * If t's size is equal to or exceeds this limit, ChanOf panics.
        * @see https://pkg.go.dev/reflect/#ChanOf
    **/
    static public inline function chanOf(_dir:ChanDir, _t:Type_):go._internal.reflect.Reflect_type_.Type_ return go._internal.reflect.Reflect_chanof.chanOf(_dir, _t);
    /**
        * MapOf returns the map type with the given key and element types.
        * For example, if k represents int and e represents string,
        * MapOf(k, e) represents map[int]string.
        * 
        * If the key type is not a valid map key type (that is, if it does
        * not implement Go's == operator), MapOf panics.
        * @see https://pkg.go.dev/reflect/#MapOf
    **/
    static public inline function mapOf(_key:Type_, _elem:Type_):go._internal.reflect.Reflect_type_.Type_ return go._internal.reflect.Reflect_mapof.mapOf(_key, _elem);
    /**
        * FuncOf returns the function type with the given argument and result types.
        * For example if k represents int and e represents string,
        * FuncOf([]Type{k}, []Type{e}, false) represents func(int) string.
        * 
        * The variadic argument controls whether the function is variadic. FuncOf
        * panics if the in[len(in)-1] does not represent a slice and variadic is
        * true.
        * @see https://pkg.go.dev/reflect/#FuncOf
    **/
    static public inline function funcOf(_in:go.Slice<go._internal.reflect.Reflect_type_.Type_>, _out:go.Slice<go._internal.reflect.Reflect_type_.Type_>, _variadic:Bool):go._internal.reflect.Reflect_type_.Type_ return go._internal.reflect.Reflect_funcof.funcOf(_in, _out, _variadic);
    /**
        * SliceOf returns the slice type with element type t.
        * For example, if t represents int, SliceOf(t) represents []int.
        * @see https://pkg.go.dev/reflect/#SliceOf
    **/
    static public inline function sliceOf(_t:Type_):go._internal.reflect.Reflect_type_.Type_ return go._internal.reflect.Reflect_sliceof.sliceOf(_t);
    /**
        * StructOf returns the struct type containing fields.
        * The Offset and Index fields are ignored and computed as they would be
        * by the compiler.
        * 
        * StructOf currently does not generate wrapper methods for embedded
        * fields and panics if passed unexported StructFields.
        * These limitations may be lifted in a future version.
        * @see https://pkg.go.dev/reflect/#StructOf
    **/
    static public inline function structOf(_fields:go.Slice<go._internal.reflect.Reflect_structfield.StructField>):go._internal.reflect.Reflect_type_.Type_ return go._internal.reflect.Reflect_structof.structOf(_fields);
    /**
        * ArrayOf returns the array type with the given length and element type.
        * For example, if t represents int, ArrayOf(5, t) represents [5]int.
        * 
        * If the resulting type would be larger than the available address space,
        * ArrayOf panics.
        * @see https://pkg.go.dev/reflect/#ArrayOf
    **/
    static public inline function arrayOf(_length:go.GoInt, _elem:Type_):go._internal.reflect.Reflect_type_.Type_ return go._internal.reflect.Reflect_arrayof.arrayOf(_length, _elem);
    /**
        * Append appends the values x to a slice s and returns the resulting slice.
        * As in Go, each x's value must be assignable to the slice's element type.
        * @see https://pkg.go.dev/reflect/#Append
    **/
    static public inline function append(_s:Value, _x:haxe.Rest<Value>):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_append.append(_s, ...[for (i in _x) i]);
    /**
        * AppendSlice appends a slice t to a slice s and returns the resulting slice.
        * The slices s and t must have the same element type.
        * @see https://pkg.go.dev/reflect/#AppendSlice
    **/
    static public inline function appendSlice(_s:Value, _t:Value):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_appendslice.appendSlice(_s, _t);
    /**
        * Copy copies the contents of src into dst until either
        * dst has been filled or src has been exhausted.
        * It returns the number of elements copied.
        * Dst and src each must have kind Slice or Array, and
        * dst and src must have the same element type.
        * 
        * As a special case, src can have kind String if the element type of dst is kind Uint8.
        * @see https://pkg.go.dev/reflect/#Copy
    **/
    static public inline function copy(_dst:Value, _src:Value):go.GoInt return go._internal.reflect.Reflect_copy.copy(_dst, _src);
    /**
        * Select executes a select operation described by the list of cases.
        * Like the Go select statement, it blocks until at least one of the cases
        * can proceed, makes a uniform pseudo-random choice,
        * and then executes that case. It returns the index of the chosen case
        * and, if that case was a receive operation, the value received and a
        * boolean indicating whether the value corresponds to a send on the channel
        * (as opposed to a zero value received because the channel is closed).
        * Select supports a maximum of 65536 cases.
        * @see https://pkg.go.dev/reflect/#Select
    **/
    static public inline function select(_cases:go.Slice<go._internal.reflect.Reflect_selectcase.SelectCase>):{ var _0 : go.GoInt; var _1 : go._internal.reflect.Reflect_value.Value; var _2 : Bool; } return go._internal.reflect.Reflect_select.select(_cases);
    /**
        * MakeSlice creates a new zero-initialized slice value
        * for the specified slice type, length, and capacity.
        * @see https://pkg.go.dev/reflect/#MakeSlice
    **/
    static public inline function makeSlice(_typ:Type_, _len:go.GoInt, _cap:go.GoInt):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_makeslice.makeSlice(_typ, _len, _cap);
    /**
        * MakeChan creates a new channel with the specified type and buffer size.
        * @see https://pkg.go.dev/reflect/#MakeChan
    **/
    static public inline function makeChan(_typ:Type_, _buffer:go.GoInt):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_makechan.makeChan(_typ, _buffer);
    /**
        * MakeMap creates a new map with the specified type.
        * @see https://pkg.go.dev/reflect/#MakeMap
    **/
    static public inline function makeMap(_typ:Type_):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_makemap.makeMap(_typ);
    /**
        * MakeMapWithSize creates a new map with the specified type
        * and initial space for approximately n elements.
        * @see https://pkg.go.dev/reflect/#MakeMapWithSize
    **/
    static public inline function makeMapWithSize(_typ:Type_, _n:go.GoInt):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_makemapwithsize.makeMapWithSize(_typ, _n);
    /**
        * Indirect returns the value that v points to.
        * If v is a nil pointer, Indirect returns a zero Value.
        * If v is not a pointer, Indirect returns v.
        * @see https://pkg.go.dev/reflect/#Indirect
    **/
    static public inline function indirect(_v:Value):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_indirect.indirect(_v);
    /**
        * ValueOf returns a new Value initialized to the concrete value
        * stored in the interface i. ValueOf(nil) returns the zero Value.
        * @see https://pkg.go.dev/reflect/#ValueOf
    **/
    static public inline function valueOf(_i:go.AnyInterface):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_valueof.valueOf(_i);
    /**
        * Zero returns a Value representing the zero value for the specified type.
        * The result is different from the zero value of the Value struct,
        * which represents no value at all.
        * For example, Zero(TypeOf(42)) returns a Value with Kind Int and value 0.
        * The returned value is neither addressable nor settable.
        * @see https://pkg.go.dev/reflect/#Zero
    **/
    static public inline function zero(_typ:Type_):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_zero.zero(_typ);
    /**
        * New returns a Value representing a pointer to a new zero value
        * for the specified type. That is, the returned Value's Type is PointerTo(typ).
        * @see https://pkg.go.dev/reflect/#New_
    **/
    static public inline function new_(_typ:Type_):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_new_.new_(_typ);
    /**
        * NewAt returns a Value representing a pointer to a value of the
        * specified type, using p as that pointer.
        * @see https://pkg.go.dev/reflect/#NewAt
    **/
    static public inline function newAt(_typ:Type_, _p:go._internal.unsafe.Unsafe.UnsafePointer):go._internal.reflect.Reflect_value.Value return go._internal.reflect.Reflect_newat.newAt(_typ, _p);
    /**
        * VisibleFields returns all the visible fields in t, which must be a
        * struct type. A field is defined as visible if it's accessible
        * directly with a FieldByName call. The returned fields include fields
        * inside anonymous struct members and unexported fields. They follow
        * the same order found in the struct, with anonymous fields followed
        * immediately by their promoted fields.
        * 
        * For each element e of the returned slice, the corresponding field
        * can be retrieved from a value v of type t by calling v.FieldByIndex(e.Index).
        * @see https://pkg.go.dev/reflect/#VisibleFields
    **/
    static public inline function visibleFields(_t:Type_):go.Slice<go._internal.reflect.Reflect_structfield.StructField> return go._internal.reflect.Reflect_visiblefields.visibleFields(_t);
}
