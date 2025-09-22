package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:structInit @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack_static_extension.T_directionalStatusStack_static_extension) @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_directionalstatusstack_static_extension.T_directionalStatusStack_static_extension) class T_directionalStatusStack {
    public var _stackCounter : go.GoInt = 0;
    public var _embeddingLevelStack : go.GoArray<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level> = new go.GoArray<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>(126, 126).__setNumber32__();
    public var _overrideStatusStack : go.GoArray<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_> = new go.GoArray<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>(126, 126).__setNumber32__();
    public var _isolateStatusStack : go.GoArray<Bool> = new go.GoArray<Bool>(126, 126);
    public function new(?_stackCounter:go.GoInt, ?_embeddingLevelStack:go.GoArray<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>, ?_overrideStatusStack:go.GoArray<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>, ?_isolateStatusStack:go.GoArray<Bool>) {
        if (_stackCounter != null) this._stackCounter = _stackCounter;
        if (_embeddingLevelStack != null) this._embeddingLevelStack = _embeddingLevelStack;
        if (_overrideStatusStack != null) this._overrideStatusStack = _overrideStatusStack;
        if (_isolateStatusStack != null) this._isolateStatusStack = _isolateStatusStack;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_stackCounter", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_embeddingLevelStack", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_t_leveldott_level.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_t_leveldotT_level }, 126) }, optional : false }, { name : "_overrideStatusStack", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_class_dotclass_.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_class_dotClass_ }, 126) }, optional : false }, { name : "_isolateStatusStack", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, 126) }, optional : false }])));
    public function __copy__() {
        return new T_directionalStatusStack(_stackCounter, _embeddingLevelStack, _overrideStatusStack, _isolateStatusStack);
    }
}
