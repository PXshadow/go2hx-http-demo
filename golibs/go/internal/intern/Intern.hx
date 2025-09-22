package go.internal.intern;
/**
    * A Value pointer is the handle to an underlying comparable value.
    * See func Get for how Value pointers may be used.
    
    
    * @see https://pkg.go.dev/internal/intern/#Value
**/
@:eager typedef Value = go._internal.internal.intern.Intern_value.Value;
@:eager typedef Value_asInterface = go._internal.internal.intern.Intern_value_asinterface.Value_asInterface;
@:eager typedef ValuePointer = go._internal.internal.intern.Intern_valuepointer.ValuePointer;
@:eager typedef ValuePointer_asInterface = go._internal.internal.intern.Intern_valuepointer_asinterface.ValuePointer_asInterface;
@:eager typedef ValuePointerPointer = go._internal.internal.intern.Intern_valuepointerpointer.ValuePointerPointer;
/**
    * Package intern lets you make smaller comparable values by boxing
    * a larger comparable value (such as a 16 byte string header) down
    * into a globally unique 8 byte pointer.
    * 
    * The globally unique pointers are garbage collected with weak
    * references and finalizers. This package hides that.
**/
class Intern {
    /**
        * Get returns a pointer representing the comparable value cmpVal.
        * 
        * The returned pointer will be the same for Get(v) and Get(v2)
        * if and only if v == v2, and can be used as a map key.
        * @see https://pkg.go.dev/internal/intern/#Get
    **/
    static public inline function get(_cmpVal:go.AnyInterface):go.Ref<go._internal.internal.intern.Intern_value.Value> return go._internal.internal.intern.Intern_get.get(_cmpVal);
    /**
        * GetByString is identical to Get, except that it is specialized for strings.
        * This avoids an allocation from putting a string into an interface{}
        * to pass as an argument to Get.
        * @see https://pkg.go.dev/internal/intern/#GetByString
    **/
    static public inline function getByString(_s:go.GoString):go.Ref<go._internal.internal.intern.Intern_value.Value> return go._internal.internal.intern.Intern_getbystring.getByString(_s);
}
