package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.net.Net.T_pipe_asInterface) class T_pipe_static_extension {
    @:keep
    @:tdfield
    static public function close( _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe>):go.Error {
        @:recv var _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L236"
        (@:checkr _p ?? throw "null pointer dereference")._once.do_(function():Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L236"
            if ((@:checkr _p ?? throw "null pointer dereference")._localDone != null) (@:checkr _p ?? throw "null pointer dereference")._localDone.__close__();
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L237"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setWriteDeadline( _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L228"
        if ((go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._localDone) || go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._remoteDone) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L229"
            return go._internal.io.Io_errclosedpipe.errClosedPipe;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L231"
        (@:checkr _p ?? throw "null pointer dereference")._writeDeadline._set(_t?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L232"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setReadDeadline( _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L220"
        if ((go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._localDone) || go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._remoteDone) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L221"
            return go._internal.io.Io_errclosedpipe.errClosedPipe;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L223"
        (@:checkr _p ?? throw "null pointer dereference")._readDeadline._set(_t?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L224"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setDeadline( _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L211"
        if ((go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._localDone) || go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._remoteDone) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L212"
            return go._internal.io.Io_errclosedpipe.errClosedPipe;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L214"
        (@:checkr _p ?? throw "null pointer dereference")._readDeadline._set(_t?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L215"
        (@:checkr _p ?? throw "null pointer dereference")._writeDeadline._set(_t?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L216"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _write( _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L182"
            if (go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._localDone)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L184"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_errclosedpipe.errClosedPipe };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            } else if (go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._remoteDone)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L186"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_errclosedpipe.errClosedPipe };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            } else if (go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._writeDeadline._wait())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L188"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.os.Os_errdeadlineexceeded.errDeadlineExceeded };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L191"
            (@:checkr _p ?? throw "null pointer dereference")._wrMu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._wrMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L193"
            {
                var _once = (true : Bool);
                while ((_once || ((_b.length) > (0 : go.GoInt) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L194"
                    {
                        var __select__ = true;
                        var __c__0 = (@:checkr _p ?? throw "null pointer dereference")._wrTx;
var __c__1 = null;
var __c__2 = null;
var __c__3 = null;
                        while (__select__) {
                            if ((@:checkr _p ?? throw "null pointer dereference")._wrTx != null && __c__0.__isSend__(true)) {
                                __select__ = false;
                                {
                                    __c__0.__send__(_b);
                                    {
                                        var _nw = ((@:checkr _p ?? throw "null pointer dereference")._wrRx.__get__() : go.GoInt);
                                        _b = (_b.__slice__(_nw) : go.Slice<go.GoUInt8>);
                                        _n = (_n + (_nw) : go.GoInt);
                                    };
                                };
                            } else if ({
                                if (__c__1 == null) {
                                    __c__1 = (@:checkr _p ?? throw "null pointer dereference")._localDone;
                                };
                                __c__1 != null && __c__1.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__1.__get__();
                                    {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L200"
                                        {
                                            final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : go._internal.io.Io_errclosedpipe.errClosedPipe };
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
                            } else if ({
                                if (__c__2 == null) {
                                    __c__2 = (@:checkr _p ?? throw "null pointer dereference")._remoteDone;
                                };
                                __c__2 != null && __c__2.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__2.__get__();
                                    {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L202"
                                        {
                                            final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : go._internal.io.Io_errclosedpipe.errClosedPipe };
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
                            } else if ({
                                if (__c__3 == null) {
                                    __c__3 = (@:checkr _p ?? throw "null pointer dereference")._writeDeadline._wait();
                                };
                                __c__3 != null && __c__3.__isGet__(true);
                            }) {
                                __select__ = false;
                                {
                                    __c__3.__get__();
                                    {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L204"
                                        {
                                            final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : go._internal.os.Os_errdeadlineexceeded.errDeadlineExceeded };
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
__c__2.__reset__();
__c__3.__reset__();
                    };
                    _once = false;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L207"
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
    static public function write( _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe> = _p;
        var __tmp__ = _p._write(_b), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L175"
        if (((_err != null) && (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) != ({
            final __t__ = go._internal.io.Io_errclosedpipe.errClosedPipe;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool)) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : ("pipe" : go.GoString), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L178"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _read( _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe> = _p;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L150"
        if (go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._localDone)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L152"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_errclosedpipe.errClosedPipe };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        } else if (go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._remoteDone)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L154"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        } else if (go._internal.net.Net__isclosedchan._isClosedChan((@:checkr _p ?? throw "null pointer dereference")._readDeadline._wait())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L156"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.os.Os_errdeadlineexceeded.errDeadlineExceeded };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L159"
        {
            {
                var __select__ = true;
                var __c__0 = null;
var __c__1 = null;
var __c__2 = null;
var __c__3 = null;
                while (__select__) {
                    if ({
                        if (__c__0 == null) {
                            __c__0 = (@:checkr _p ?? throw "null pointer dereference")._rdRx;
                        };
                        __c__0 != null && __c__0.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            var _bw = __c__0.__get__();
                            {
                                var _nr = (_b.__copyTo__(_bw) : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L162"
                                (@:checkr _p ?? throw "null pointer dereference")._rdTx.__send__(_nr);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L163"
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
                            __c__1 = (@:checkr _p ?? throw "null pointer dereference")._localDone;
                        };
                        __c__1 != null && __c__1.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__1.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L165"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_errclosedpipe.errClosedPipe };
                                    _n = __tmp__._0;
                                    _err = __tmp__._1;
                                    __tmp__;
                                };
                            };
                        };
                    } else if ({
                        if (__c__2 == null) {
                            __c__2 = (@:checkr _p ?? throw "null pointer dereference")._remoteDone;
                        };
                        __c__2 != null && __c__2.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__2.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L167"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                                    _n = __tmp__._0;
                                    _err = __tmp__._1;
                                    __tmp__;
                                };
                            };
                        };
                    } else if ({
                        if (__c__3 == null) {
                            __c__3 = (@:checkr _p ?? throw "null pointer dereference")._readDeadline._wait();
                        };
                        __c__3 != null && __c__3.__isGet__(true);
                    }) {
                        __select__ = false;
                        {
                            __c__3.__get__();
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L169"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.os.Os_errdeadlineexceeded.errDeadlineExceeded };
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
__c__2.__reset__();
__c__3.__reset__();
            };
            return { _0 : _n, _1 : _err };
        };
    }
    @:keep
    @:tdfield
    static public function read( _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.net.Net_t_pipe.T_pipe> = _p;
        var __tmp__ = _p._read(_b), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L143"
        if (((_err != null && ({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) != (({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool) && (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) != ({
            final __t__ = go._internal.io.Io_errclosedpipe.errClosedPipe;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool)) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("read" : go.GoString), net : ("pipe" : go.GoString), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L146"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function remoteAddr( _:go.Ref<go._internal.net.Net_t_pipe.T_pipe>):go._internal.net.Net_addr.Addr {
        @:recv var _:go.Ref<go._internal.net.Net_t_pipe.T_pipe> = _;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L139"
        return go.Go.asInterface((new go._internal.net.Net_t_pipeaddr.T_pipeAddr() : go._internal.net.Net_t_pipeaddr.T_pipeAddr), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_pipeaddrdott_pipeaddr.__type__godot_internaldotnetdotNet_t_pipeaddrdotT_pipeAddr);
    }
    @:keep
    @:tdfield
    static public function localAddr( _:go.Ref<go._internal.net.Net_t_pipe.T_pipe>):go._internal.net.Net_addr.Addr {
        @:recv var _:go.Ref<go._internal.net.Net_t_pipe.T_pipe> = _;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/pipe.go#L138"
        return go.Go.asInterface((new go._internal.net.Net_t_pipeaddr.T_pipeAddr() : go._internal.net.Net_t_pipeaddr.T_pipeAddr), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_pipeaddrdott_pipeaddr.__type__godot_internaldotnetdotNet_t_pipeaddrdotT_pipeAddr);
    }
}
