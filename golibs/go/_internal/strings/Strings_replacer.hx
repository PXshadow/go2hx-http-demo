package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.strings.Strings_replacer_static_extension.Replacer_static_extension) @:using(go._internal.strings.Strings_replacer_static_extension.Replacer_static_extension) class Replacer {
    public var _once : go._internal.sync.Sync_once.Once = ({} : go._internal.sync.Sync_once.Once);
    public var _r : go._internal.strings.Strings_t_replacer.T_replacer = (null : go._internal.strings.Strings_t_replacer.T_replacer);
    public var _oldnew : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public function new(?_once:go._internal.sync.Sync_once.Once, ?_r:go._internal.strings.Strings_t_replacer.T_replacer, ?_oldnew:go.Slice<go.GoString>) {
        if (_once != null) this._once = _once;
        if (_r != null) this._r = _r;
        if (_oldnew != null) this._oldnew = _oldnew;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_once", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_oncedotonce.__type__godot_internaldotsyncdotSync_oncedotOnce }, optional : false }, { name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_replacerdott_replacer.__type__godot_internaldotstringsdotStrings_t_replacerdotT_replacer }, optional : false }, { name : "_oldnew", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Replacer(_once, _r, _oldnew);
    }
}
