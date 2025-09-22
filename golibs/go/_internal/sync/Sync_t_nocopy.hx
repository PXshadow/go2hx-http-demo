package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_t_nocopy_static_extension.T_noCopy_static_extension) @:using(go._internal.sync.Sync_t_nocopy_static_extension.T_noCopy_static_extension) class T_noCopy {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new T_noCopy();
    }
}
