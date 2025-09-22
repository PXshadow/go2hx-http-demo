package go._internal.internal.godebug;
@:keep @:allow(go._internal.internal.godebug.Godebug.Setting_asInterface) class Setting_static_extension {
    @:keep
    @:tdfield
    static public function value( _s:go.Ref<go._internal.internal.godebug.Godebug_setting.Setting>):go.GoString return "";
    @:keep
    @:tdfield
    static public function _register( _s:go.Ref<go._internal.internal.godebug.Godebug_setting.Setting>):Void {
        @:recv var _s:go.Ref<go._internal.internal.godebug.Godebug_setting.Setting> = _s;
    }
    @:keep
    @:tdfield
    static public function incNonDefault( _s:go.Ref<go._internal.internal.godebug.Godebug_setting.Setting>):Void {
        @:recv var _s:go.Ref<go._internal.internal.godebug.Godebug_setting.Setting> = _s;
    }
    @:keep
    @:tdfield
    static public function string( _s:go.Ref<go._internal.internal.godebug.Godebug_setting.Setting>):go.GoString {
        @:recv var _s:go.Ref<go._internal.internal.godebug.Godebug_setting.Setting> = _s;
        trace("funclit");
        throw "not implemented: string";
    }
    @:keep
    @:tdfield
    static public function undocumented( _s:go.Ref<go._internal.internal.godebug.Godebug_setting.Setting>):Bool {
        @:recv var _s:go.Ref<go._internal.internal.godebug.Godebug_setting.Setting> = _s;
        trace("funclit");
        throw "not implemented: undocumented";
    }
    @:keep
    @:tdfield
    static public function name( _s:go.Ref<go._internal.internal.godebug.Godebug_setting.Setting>):go.GoString {
        @:recv var _s:go.Ref<go._internal.internal.godebug.Godebug_setting.Setting> = _s;
        trace("funclit");
        throw "not implemented: name";
    }
}
