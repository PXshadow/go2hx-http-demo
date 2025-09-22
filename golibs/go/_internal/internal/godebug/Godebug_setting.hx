package go._internal.internal.godebug;
@:structInit @:using(go._internal.internal.godebug.Godebug_setting_static_extension.Setting_static_extension) @:using(go._internal.internal.godebug.Godebug_setting_static_extension.Setting_static_extension) class Setting {
    public var _name : go.GoString = "";
    public var _once : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    @:embedded
    public var _setting : go.Ref<go._internal.internal.godebug.Godebug_t_setting.T_setting> = (null : go.Ref<go._internal.internal.godebug.Godebug_t_setting.T_setting>);
    public function new(?_name:go.GoString, ?_once:go._internal.sync.Sync_once.Once, ?_setting:go.Ref<go._internal.internal.godebug.Godebug_t_setting.T_setting>) {
        if (_name != null) this._name = _name;
        if (_once != null) this._once = _once;
        if (_setting != null) this._setting = _setting;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_once", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false }, { name : "_setting", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotgodebugdotgodebug_t_settingdott_setting.__type__godot_internaldotinternaldotgodebugdotGodebug_t_settingdotT_setting }) }, optional : false }])));
    public function __copy__() {
        return new Setting(_name, _once, _setting);
    }
}
