package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_value_static_extension.Value_static_extension) @:using(go._internal.reflect.Reflect_value_static_extension.Value_static_extension) class Value {
    @:embedded
    public var _flag : go._internal.reflect.Reflect_t_flag.T_flag = (new go.GoUIntptr(0) : go._internal.reflect.Reflect_t_flag.T_flag);
    public var value : go.AnyInterface;
    @:local
    var underlyingValue : Dynamic;
    public var underlyingIndex : go.GoInt = -1;
    @:local
    var underlyingKey : Dynamic = null;
    public var canAddrBool : Bool = false;
    public var notSetBool : Bool = false;
    dynamic public function string():go.GoString @:splitdeps {
        var _v = this;
        if (@:privateAccess _v.value == null) {
            return "<invalid Value>";
        };
        var value = @:privateAccess _v.value.value;
        final t:go._internal.internal.reflect.GoType = @:privateAccess _v.value.type._common();
        if (go._internal.internal.reflect.Reflect.isNamed(t)) {
            switch std.Type.typeof(value) {
                case std.Type.ValueType.TClass(c):
                    final name = std.Type.getClassName(c);
if (std.StringTools.endsWith(name, "_asInterface")) value = (value : Dynamic).__underlying__().value;
                default:
                    final _ = false;
            };
        };
        if (go._internal.internal.reflect.Reflect.isPointer(t)) {
            @:privateAccess _v.value.type.gt = go._internal.internal.reflect.Reflect.getElem(t);
            value = (value : go.Pointer<Dynamic>).value;
        };
        final underlyingType = go._internal.internal.reflect.Reflect.getUnderlying(t);
        switch (underlyingType) {
            case go._internal.internal.reflect.GoType.basic(kind):
                switch kind {
                case string_kind:
                    return value;
                default:
                    final _ = false;
            };
            default:
                final _ = false;
        };
        return "<" + _v.type().string() + " Value>";
    };
    public function new(?_flag:go._internal.reflect.Reflect_t_flag.T_flag, ?value:go.AnyInterface, ?underlyingValue:Dynamic, ?underlyingIndex:go.GoInt, ?underlyingKey:Dynamic, ?canAddrBool:Bool, ?notSetBool:Bool, ?string) {
        if (_flag != null) this._flag = _flag;
        if (value != null) this.value = value;
        if (underlyingValue != null) this.underlyingValue = underlyingValue;
        if (underlyingIndex != null) this.underlyingIndex = underlyingIndex;
        if (underlyingKey != null) this.underlyingKey = underlyingKey;
        if (canAddrBool != null) this.canAddrBool = canAddrBool;
        if (notSetBool != null) this.notSetBool = notSetBool;
        if (string != null) this.string = string;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_flag", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_t_flagdott_flag.__type__godot_internaldotreflectdotReflect_t_flagdotT_flag }, optional : false }])));
    public function __copy__() {
        return new Value(_flag, value, underlyingValue, underlyingIndex, underlyingKey, canAddrBool, notSetBool);
    }
}
