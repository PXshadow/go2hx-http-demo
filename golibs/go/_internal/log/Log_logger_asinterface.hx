package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
class Logger_asInterface {
    @:keep
    public dynamic function writer():go._internal.io.Io_writer.Writer return @:_0 __self__.value.writer();
    @:keep
    public dynamic function setPrefix(_prefix:go.GoString):Void @:_0 __self__.value.setPrefix(_prefix);
    @:keep
    public dynamic function prefix():go.GoString return @:_0 __self__.value.prefix();
    @:keep
    public dynamic function setFlags(_flag:go.GoInt):Void @:_0 __self__.value.setFlags(_flag);
    @:keep
    public dynamic function flags():go.GoInt return @:_0 __self__.value.flags();
    @:keep
    public dynamic function panicln(_v:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value.panicln(..._v);
    @:keep
    public dynamic function panicf(_format:go.GoString, _v:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value.panicf(_format, ..._v);
    @:keep
    public dynamic function panic(_v:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value.panic(..._v);
    @:keep
    public dynamic function fatalln(_v:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value.fatalln(..._v);
    @:keep
    public dynamic function fatalf(_format:go.GoString, _v:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value.fatalf(_format, ..._v);
    @:keep
    public dynamic function fatal(_v:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value.fatal(..._v);
    @:keep
    public dynamic function println(_v:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value.println(..._v);
    @:keep
    public dynamic function printf(_format:go.GoString, _v:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value.printf(_format, ..._v);
    @:keep
    public dynamic function print(_v:haxe.Rest<go.AnyInterface>):Void @:_0 __self__.value.print(..._v);
    @:keep
    public dynamic function _output(_pc:go.GoUIntptr, _calldepth:go.GoInt, _appendOutput:go.Slice<go.GoUInt8> -> go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value._output(_pc, _calldepth, _appendOutput);
    @:keep
    public dynamic function output(_calldepth:go.GoInt, _s:go.GoString):go.Error return @:_0 __self__.value.output(_calldepth, _s);
    @:keep
    public dynamic function setOutput(_w:go._internal.io.Io_writer.Writer):Void @:_0 __self__.value.setOutput(_w);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.log.Log_loggerpointer.LoggerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
