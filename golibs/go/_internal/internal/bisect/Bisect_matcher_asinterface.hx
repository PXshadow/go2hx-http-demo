package go._internal.internal.bisect;
class Matcher_asInterface {
    @:keep
    public dynamic function _stack(_w:go._internal.internal.bisect.Bisect_writer.Writer):Bool return @:_0 __self__.value._stack(_w);
    @:keep
    public dynamic function stack(_w:go._internal.internal.bisect.Bisect_writer.Writer):Bool return @:_0 __self__.value.stack(_w);
    @:keep
    public dynamic function _fileLine(_w:go._internal.internal.bisect.Bisect_writer.Writer, _file:go.GoString, _line:go.GoInt):Bool return @:_0 __self__.value._fileLine(_w, _file, _line);
    @:keep
    public dynamic function fileLine(_w:go._internal.internal.bisect.Bisect_writer.Writer, _file:go.GoString, _line:go.GoInt):Bool return @:_0 __self__.value.fileLine(_w, _file, _line);
    @:keep
    public dynamic function _matchResult(_id:go.GoUInt64):Bool return @:_0 __self__.value._matchResult(_id);
    @:keep
    public dynamic function shouldPrint(_id:go.GoUInt64):Bool return @:_0 __self__.value.shouldPrint(_id);
    @:keep
    public dynamic function shouldEnable(_id:go.GoUInt64):Bool return @:_0 __self__.value.shouldEnable(_id);
    @:keep
    public dynamic function markerOnly():Bool return @:_0 __self__.value.markerOnly();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.bisect.Bisect_matcherpointer.MatcherPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
