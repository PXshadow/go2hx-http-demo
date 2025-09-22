package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
@:structInit @:using(go._internal.strconv.Strconv_t_leftcheat_static_extension.T_leftCheat_static_extension) @:using(go._internal.strconv.Strconv_t_leftcheat_static_extension.T_leftCheat_static_extension) class T_leftCheat {
    public var _delta : go.GoInt = 0;
    public var _cutoff : go.GoString = "";
    public function new(?_delta:go.GoInt, ?_cutoff:go.GoString) {
        if (_delta != null) this._delta = _delta;
        if (_cutoff != null) this._cutoff = _cutoff;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_delta", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_cutoff", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new T_leftCheat(_delta, _cutoff);
    }
}
