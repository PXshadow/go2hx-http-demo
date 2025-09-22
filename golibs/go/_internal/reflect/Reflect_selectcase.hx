package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_selectcase_static_extension.SelectCase_static_extension) @:using(go._internal.reflect.Reflect_selectcase_static_extension.SelectCase_static_extension) class SelectCase {
    public var dir : go._internal.reflect.Reflect_selectdir.SelectDir = ((0 : go.GoInt) : go._internal.reflect.Reflect_selectdir.SelectDir);
    public var chan : go._internal.reflect.Reflect_value.Value = ({} : go._internal.reflect.Reflect_value.Value);
    public var send : go._internal.reflect.Reflect_value.Value = ({} : go._internal.reflect.Reflect_value.Value);
    public function new(?dir:go._internal.reflect.Reflect_selectdir.SelectDir, ?chan:go._internal.reflect.Reflect_value.Value, ?send:go._internal.reflect.Reflect_value.Value) {
        if (dir != null) this.dir = dir;
        if (chan != null) this.chan = chan;
        if (send != null) this.send = send;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "dir", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_selectdirdotselectdir.__type__godot_internaldotreflectdotReflect_selectdirdotSelectDir }, optional : false }, { name : "chan", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_valuedotvalue.__type__godot_internaldotreflectdotReflect_valuedotValue }, optional : false }, { name : "send", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_valuedotvalue.__type__godot_internaldotreflectdotReflect_valuedotValue }, optional : false }])));
    public function __copy__() {
        return new SelectCase(dir, chan, send);
    }
}
