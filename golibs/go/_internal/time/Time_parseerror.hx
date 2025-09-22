package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.time.Time_parseerror_static_extension.ParseError_static_extension) @:using(go._internal.time.Time_parseerror_static_extension.ParseError_static_extension) class ParseError {
    public var layout : go.GoString = "";
    public var value : go.GoString = "";
    public var layoutElem : go.GoString = "";
    public var valueElem : go.GoString = "";
    public var message : go.GoString = "";
    public function new(?layout:go.GoString, ?value:go.GoString, ?layoutElem:go.GoString, ?valueElem:go.GoString, ?message:go.GoString) {
        if (layout != null) this.layout = layout;
        if (value != null) this.value = value;
        if (layoutElem != null) this.layoutElem = layoutElem;
        if (valueElem != null) this.valueElem = valueElem;
        if (message != null) this.message = message;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "layout", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "layoutElem", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "valueElem", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "message", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new ParseError(layout, value, layoutElem, valueElem, message);
    }
}
