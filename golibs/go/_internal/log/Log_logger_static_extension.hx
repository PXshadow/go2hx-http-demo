package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.log.Log.Logger_asInterface) class Logger_static_extension {
    @:keep
    @:tdfield
    static public function writer( _l:go.Ref<go._internal.log.Log_logger.Logger>):go._internal.io.Io_writer.Writer {
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L347"
            (@:checkr _l ?? throw "null pointer dereference")._outMu.lock();
            {
                final __f__ = (@:checkr _l ?? throw "null pointer dereference")._outMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L349"
            {
                final __ret__:go._internal.io.Io_writer.Writer = (@:checkr _l ?? throw "null pointer dereference")._out;
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go._internal.io.Io_writer.Writer);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go._internal.io.Io_writer.Writer);
            };
        };
    }
    @:keep
    @:tdfield
    static public function setPrefix( _l:go.Ref<go._internal.log.Log_logger.Logger>, _prefix:go.GoString):Void {}
    @:keep
    @:tdfield
    static public function prefix( _l:go.Ref<go._internal.log.Log_logger.Logger>):go.GoString return "";
    @:keep
    @:tdfield
    static public function setFlags( _l:go.Ref<go._internal.log.Log_logger.Logger>, _flag:go.GoInt):Void {
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L329"
        (@:checkr _l ?? throw "null pointer dereference")._flag.store((_flag : go.GoInt32));
    }
    @:keep
    @:tdfield
    static public function flags( _l:go.Ref<go._internal.log.Log_logger.Logger>):go.GoInt {
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L323"
        return ((@:checkr _l ?? throw "null pointer dereference")._flag.load() : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function panicln( _l:go.Ref<go._internal.log.Log_logger.Logger>, _v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        var _s = (go._internal.fmt.Fmt_sprintln.sprintln(...(_v : Array<go.AnyInterface>))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L316"
        _l.output((2 : go.GoInt), _s?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L317"
        throw new go.AnyInterface(_s, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function panicf( _l:go.Ref<go._internal.log.Log_logger.Logger>, _format:go.GoString, _v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        var _s = (go._internal.fmt.Fmt_sprintf.sprintf(_format?.__copy__(), ...(_v : Array<go.AnyInterface>))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L309"
        _l.output((2 : go.GoInt), _s?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L310"
        throw new go.AnyInterface(_s, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function panic( _l:go.Ref<go._internal.log.Log_logger.Logger>, _v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        var _s = (go._internal.fmt.Fmt_sprint.sprint(...(_v : Array<go.AnyInterface>))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L302"
        _l.output((2 : go.GoInt), _s?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L303"
        throw new go.AnyInterface(_s, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function fatalln( _l:go.Ref<go._internal.log.Log_logger.Logger>, _v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L295"
        _l.output((2 : go.GoInt), go._internal.fmt.Fmt_sprintln.sprintln(...(_v : Array<go.AnyInterface>))?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L296"
        #if (sys || hxnodejs) Sys.exit((1 : go.GoInt)) #else null #end;
    }
    @:keep
    @:tdfield
    static public function fatalf( _l:go.Ref<go._internal.log.Log_logger.Logger>, _format:go.GoString, _v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L289"
        _l.output((2 : go.GoInt), go._internal.fmt.Fmt_sprintf.sprintf(_format?.__copy__(), ...(_v : Array<go.AnyInterface>))?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L290"
        #if (sys || hxnodejs) Sys.exit((1 : go.GoInt)) #else null #end;
    }
    @:keep
    @:tdfield
    static public function fatal( _l:go.Ref<go._internal.log.Log_logger.Logger>, _v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L283"
        _l.output((2 : go.GoInt), go._internal.fmt.Fmt_sprint.sprint(...(_v : Array<go.AnyInterface>))?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L284"
        #if (sys || hxnodejs) Sys.exit((1 : go.GoInt)) #else null #end;
    }
    @:keep
    @:tdfield
    static public function println( _l:go.Ref<go._internal.log.Log_logger.Logger>, _v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L276"
        _l._output((new go.GoUIntptr(0) : go.GoUIntptr), (2 : go.GoInt), function(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L277"
            return go._internal.fmt.Fmt_appendln.appendln(_b, ...(_v : Array<go.AnyInterface>));
        });
    }
    @:keep
    @:tdfield
    static public function printf( _l:go.Ref<go._internal.log.Log_logger.Logger>, _format:go.GoString, _v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L268"
        _l._output((new go.GoUIntptr(0) : go.GoUIntptr), (2 : go.GoInt), function(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L269"
            return go._internal.fmt.Fmt_appendf.appendf(_b, _format?.__copy__(), ...(_v : Array<go.AnyInterface>));
        });
    }
    @:keep
    @:tdfield
    static public function print( _l:go.Ref<go._internal.log.Log_logger.Logger>, _v:haxe.Rest<go.AnyInterface>):Void {
        var _v = new go.Slice<go.AnyInterface>(_v.length, 0, ..._v);
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L260"
        _l._output((new go.GoUIntptr(0) : go.GoUIntptr), (2 : go.GoInt), function(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L261"
            return go._internal.fmt.Fmt_append.append(_b, ...(_v : Array<go.AnyInterface>));
        });
    }
    @:keep
    @:tdfield
    static public function _output( _l:go.Ref<go._internal.log.Log_logger.Logger>, _pc:go.GoUIntptr, _calldepth:go.GoInt, _appendOutput:go.Slice<go.GoUInt8> -> go.Slice<go.GoUInt8>):go.Error {
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L203"
            if ((@:checkr _l ?? throw "null pointer dereference")._isDiscard.load()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L204"
                return (null : go.Error);
            };
            var _now = (go._internal.time.Time_now.now()?.__copy__() : go._internal.time.Time_time.Time);
            var _prefix = (_l.prefix()?.__copy__() : go.GoString);
            var _flag = (_l.flags() : go.GoInt);
            var _file:go.GoString = ("" : go.GoString);
            var _line:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L216"
            if ((_flag & (24 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L217"
                if (_pc == ((new go.GoUIntptr(0) : go.GoUIntptr))) {
                    var _ok:Bool = false;
                    {
                        var __tmp__ = go._internal.runtime.Runtime_caller.caller(_calldepth);
                        _file = @:tmpset0 __tmp__._1?.__copy__();
                        _line = @:tmpset0 __tmp__._2;
                        _ok = @:tmpset0 __tmp__._3;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L220"
                    if (!_ok) {
                        _file = ("???" : go.GoString);
                        _line = (0 : go.GoInt);
                    };
                } else {
                    var _fs = go._internal.runtime.Runtime_callersframes.callersFrames((new go.Slice<go.GoUIntptr>(1, 1, ...[_pc]) : go.Slice<go.GoUIntptr>));
                    var __tmp__ = _fs.next(), _f:go._internal.runtime.Runtime_frame.Frame = __tmp__._0, __0:Bool = __tmp__._1;
                    _file = _f.file?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L228"
                    if (_file == ((go.Go.str() : go.GoString))) {
                        _file = ("???" : go.GoString);
                    };
                    _line = _f.line;
                };
            };
            var _buf = go._internal.log.Log__getbuffer._getBuffer();
            {
                var _a0 = _buf;
                final __f__ = go._internal.log.Log__putbuffer._putBuffer;
                __deferstack__.unshift({ ran : false, f : () -> __f__(_a0) });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L237"
            go._internal.log.Log__formatheader._formatHeader(_buf, _now?.__copy__(), _prefix?.__copy__(), _flag, _file?.__copy__(), _line);
            @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(_appendOutput((_buf : go.Slice<go.GoUInt8>)));
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L239"
            if ((((_buf : go.Slice<go.GoUInt8>).length == (0 : go.GoInt)) || (((_buf : go.Slice<go.GoUInt8>))[(((_buf : go.Slice<go.GoUInt8>).length) - (1 : go.GoInt) : go.GoInt)] != (10 : go.GoUInt8)) : Bool)) {
                @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__((10 : go.GoUInt8)) : go.Slice<go.GoUInt8>));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L243"
            (@:checkr _l ?? throw "null pointer dereference")._outMu.lock();
            {
                final __f__ = (@:checkr _l ?? throw "null pointer dereference")._outMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var __tmp__ = (@:checkr _l ?? throw "null pointer dereference")._out.write((_buf : go.Slice<go.GoUInt8>)), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L246"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return _err;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Error);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function output( _l:go.Ref<go._internal.log.Log_logger.Logger>, _calldepth:go.GoInt, _s:go.GoString):go.Error {
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L194"
        _calldepth++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L195"
        return _l._output((new go.GoUIntptr(0) : go.GoUIntptr), _calldepth, function(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L196"
            return (_b.__append__(...(_s : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        });
    }
    @:keep
    @:tdfield
    static public function setOutput( _l:go.Ref<go._internal.log.Log_logger.Logger>, _w:go._internal.io.Io_writer.Writer):Void {
        @:recv var _l:go.Ref<go._internal.log.Log_logger.Logger> = _l;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L81"
            (@:checkr _l ?? throw "null pointer dereference")._outMu.lock();
            {
                final __f__ = (@:checkr _l ?? throw "null pointer dereference")._outMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            (@:checkr _l ?? throw "null pointer dereference")._out = _w;
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L84"
            (@:checkr _l ?? throw "null pointer dereference")._isDiscard.store(({
                final __t__ = _w;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.io.Io_discard.discard;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })));
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return;
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return;
            };
        };
    }
}
