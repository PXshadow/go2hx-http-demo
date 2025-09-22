package go._internal.internal.godebug;
@:structInit @:using(go._internal.internal.godebug.Godebug_t_setting_static_extension.T_setting_static_extension) @:using(go._internal.internal.godebug.Godebug_t_setting_static_extension.T_setting_static_extension) class T_setting {
    public var _value : go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go._internal.internal.godebug.Godebug_t_value.T_value> = ({} : go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go._internal.internal.godebug.Godebug_t_value.T_value>);
    public var _nonDefaultOnce : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _nonDefault : go._internal.sync.atomic_.Atomic__uint64.Uint64 = ({} : go._internal.sync.atomic_.Atomic__uint64.Uint64);
    public var _info : go.Ref<go._internal.internal.godebugs.Godebugs_info.Info> = (null : go.Ref<go._internal.internal.godebugs.Godebugs_info.Info>);
    public function new(?_value:go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go._internal.internal.godebug.Godebug_t_value.T_value>, ?_nonDefaultOnce:go._internal.sync.Sync_once.Once, ?_nonDefault:go._internal.sync.atomic_.Atomic__uint64.Uint64, ?_info:go.Ref<go._internal.internal.godebugs.Godebugs_info.Info>) {
        if (_value != null) this._value = _value;
        if (_nonDefaultOnce != null) this._nonDefaultOnce = _nonDefaultOnce;
        if (_nonDefault != null) this._nonDefault = _nonDefault;
        if (_info != null) this._info = _info;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_value", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__pointer_dotpointer_.__type__godot_internaldotsyncdotatomic_dotAtomic__pointer_dotPointer_ }, optional : false }, { name : "_nonDefaultOnce", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false }, { name : "_nonDefault", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__uint64dotuint64.__type__godot_internaldotsyncdotatomic_dotAtomic__uint64dotUint64 }, optional : false }, { name : "_info", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotgodebugsdotgodebugs_infodotinfo.__type__godot_internaldotinternaldotgodebugsdotGodebugs_infodotInfo }) }, optional : false }])));
    public function __copy__() {
        return new T_setting(_value, _nonDefaultOnce, _nonDefault, _info);
    }
}
