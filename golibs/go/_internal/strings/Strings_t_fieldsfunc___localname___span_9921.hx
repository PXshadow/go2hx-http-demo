package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.strings.Strings_t_fieldsfunc___localname___span_9921_static_extension.T_fieldsFunc___localname___span_9921_static_extension) @:using(go._internal.strings.Strings_t_fieldsfunc___localname___span_9921_static_extension.T_fieldsFunc___localname___span_9921_static_extension) class T_fieldsFunc___localname___span_9921 {
    public var _start : go.GoInt = 0;
    public var _end : go.GoInt = 0;
    public function new(?_start:go.GoInt, ?_end:go.GoInt) {
        if (_start != null) this._start = _start;
        if (_end != null) this._end = _end;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_start", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_end", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_fieldsFunc___localname___span_9921(_start, _end);
    }
}
