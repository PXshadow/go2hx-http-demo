package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_t_makefuncimpl_static_extension.T_makeFuncImpl_static_extension) @:using(go._internal.reflect.Reflect_t_makefuncimpl_static_extension.T_makeFuncImpl_static_extension) class T_makeFuncImpl {
    @:embedded
    public var _makeFuncCtxt : go._internal.reflect.Reflect_t_makefuncctxt.T_makeFuncCtxt = ({} : go._internal.reflect.Reflect_t_makefuncctxt.T_makeFuncCtxt);
    public function new(?_makeFuncCtxt:go._internal.reflect.Reflect_t_makefuncctxt.T_makeFuncCtxt) {
        if (_makeFuncCtxt != null) this._makeFuncCtxt = _makeFuncCtxt;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_makeFuncCtxt", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_t_makefuncctxtdott_makefuncctxt.__type__godot_internaldotreflectdotReflect_t_makefuncctxtdotT_makeFuncCtxt }, optional : false }])));
    public function __copy__() {
        return new T_makeFuncImpl(_makeFuncCtxt);
    }
}
