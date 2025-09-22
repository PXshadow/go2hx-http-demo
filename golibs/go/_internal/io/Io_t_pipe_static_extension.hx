package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.T_pipe_asInterface) class T_pipe_static_extension {
    @:keep
    @:tdfield
    static public function _writeCloseError( _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe>):go.Error {
        @:recv var _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe> = _p;
        var _werr = ((@:checkr _p ?? throw "null pointer dereference")._werr.load() : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L119"
        {
            var _rerr = ((@:checkr _p ?? throw "null pointer dereference")._rerr.load() : go.Error);
            if (((_werr == null) && (_rerr != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L120"
                return _rerr;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L122"
        return go._internal.io.Io_errclosedpipe.errClosedPipe;
    }
    @:keep
    @:tdfield
    static public function _readCloseError( _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe>):go.Error {
        @:recv var _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe> = _p;
        var _rerr = ((@:checkr _p ?? throw "null pointer dereference")._rerr.load() : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L110"
        {
            var _werr = ((@:checkr _p ?? throw "null pointer dereference")._werr.load() : go.Error);
            if (((_rerr == null) && (_werr != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L111"
                return _werr;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L113"
        return go._internal.io.Io_errclosedpipe.errClosedPipe;
    }
    @:keep
    @:tdfield
    static public function _closeWrite( _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe>, _err:go.Error):go.Error {
        @:recv var _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L99"
        if (_err == null) {
            _err = go._internal.io.Io_eof.eOF;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L102"
        (@:checkr _p ?? throw "null pointer dereference")._werr.store(_err);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L103"
        (@:checkr _p ?? throw "null pointer dereference")._once.do_(function():Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L103"
            if ((@:checkr _p ?? throw "null pointer dereference")._done != null) (@:checkr _p ?? throw "null pointer dereference")._done.__close__();
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L104"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _write( _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L77"
            {
                var __select__ = true;
                var __c__0 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = (@:checkr _p ?? throw "null pointer dereference")._done;
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__0.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L79"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _p._writeCloseError() };
                                    _n = __tmp__._0;
                                    _err = __tmp__._1;
                                    __tmp__;
                                };
                            };
                        };
                    } else {
                        __select__ = false;
                        {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L81"
                            (@:checkr _p ?? throw "null pointer dereference")._wrMu.lock();
                            {
                                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._wrMu.unlock;
                                __deferstack__.unshift({ ran : false, f : () -> __f__() });
                            };
                        };
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L85"
            {
                var _once = (true : Bool);
                while ((_once || ((_b.length) > (0 : go.GoInt) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L86"
                    {
                        var __select__ = true;
                        var __c__0 = (@:checkr _p ?? throw "null pointer dereference")._wrCh;
var __c__1 = null;
                        while (__select__) {
                            if ((@:checkr _p ?? throw "null pointer dereference")._wrCh != null && __c__0.__isSend__(true)) {
                                __select__ = false;
                                {
                                    __c__0.__send__(_b);
                                    {
                                        var _nw = ((@:checkr _p ?? throw "null pointer dereference")._rdCh.__get__() : go.GoInt);
                                        _b = (_b.__slice__(_nw) : go.Slice<go.GoUInt8>);
                                        _n = (_n + (_nw) : go.GoInt);
                                    };
                                };
                            } else if ({
                                if (__c__1 == null) {
                                    __c__1 = (@:checkr _p ?? throw "null pointer dereference")._done;
                                };
                                __c__1 != null && __c__1.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__1.__get__();
                                    {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L92"
                                        {
                                            final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _p._writeCloseError() };
                                                _n = __tmp__._0;
                                                _err = __tmp__._1;
                                                __tmp__;
                                            };
                                            _n = __ret__._0;
                                            _err = __ret__._1;
                                            for (defer in __deferstack__) {
                                                if (defer.ran) continue;
                                                defer.ran = true;
                                                defer.f();
                                            };
                                            return __ret__;
                                        };
                                    };
                                };
                            };
                            #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                            go._internal.internal.Async.tick();
                        };
                        __c__0.__reset__();
__c__1.__reset__();
                    };
                    _once = false;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L95"
            {
                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
                _n = __ret__._0;
                _err = __ret__._1;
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
                return { _0 : _n, _1 : _err };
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
                return { _0 : _n, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _closeRead( _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe>, _err:go.Error):go.Error {
        @:recv var _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L68"
        if (_err == null) {
            _err = go._internal.io.Io_errclosedpipe.errClosedPipe;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L71"
        (@:checkr _p ?? throw "null pointer dereference")._rerr.store(_err);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L72"
        (@:checkr _p ?? throw "null pointer dereference")._once.do_(function():Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L72"
            if ((@:checkr _p ?? throw "null pointer dereference")._done != null) (@:checkr _p ?? throw "null pointer dereference")._done.__close__();
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L73"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _read( _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.io.Io_t_pipe.T_pipe> = _p;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L51"
        {
            var __select__ = true;
            var __c__0 = null;
            while (__select__) {
                if ({
                    if (__c__0 == null) {
                        __c__0 = (@:checkr _p ?? throw "null pointer dereference")._done;
                    };
                    __c__0 != null && __c__0.__isGet__(true);
                }) {
                    __select__ = false;
                    {
                        __c__0.__get__();
                        {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L53"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _p._readCloseError() };
                                _n = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                        };
                    };
                } else {
                    __select__ = false;
                    {};
                };
                #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                go._internal.internal.Async.tick();
            };
            __c__0.__reset__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L57"
        {
            {
                var __select__ = true;
                var __c__0 = null;
var __c__1 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = (@:checkr _p ?? throw "null pointer dereference")._wrCh;
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            var _bw = __c__0.__get__();
                            {
                                var _nr = (_b.__copyTo__(_bw) : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L60"
                                (@:checkr _p ?? throw "null pointer dereference")._rdCh.__send__(_nr);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L61"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _nr, _1 : (null : go.Error) };
                                    _n = __tmp__._0;
                                    _err = __tmp__._1;
                                    __tmp__;
                                };
                            };
                        };
                    } else if ({
                        if (__c__1 == null) {
                            __c__1 = (@:checkr _p ?? throw "null pointer dereference")._done;
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/io/pipe.go#L63"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _p._readCloseError() };
                                    _n = __tmp__._0;
                                    _err = __tmp__._1;
                                    __tmp__;
                                };
                            };
                        };
                    };
                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                    go._internal.internal.Async.tick();
                };
                __c__0.__reset__();
__c__1.__reset__();
            };
            return { _0 : _n, _1 : _err };
        };
    }
}
