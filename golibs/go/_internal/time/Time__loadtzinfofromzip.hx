package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _loadTzinfoFromZip(_zipfile:go.GoString, _name:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var __tmp__ = go._internal.time.Time__open._open(_zipfile?.__copy__()), _fd:go.GoUIntptr = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L403"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L404"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            {
                var _a0 = _fd;
                final __f__ = go._internal.time.Time__closefd._closefd;
                __deferstack__.unshift({ ran : false, f : () -> __f__(_a0) });
            };
            {};
            var _buf = (new go.Slice<go.GoUInt8>((22 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L418"
            {
                var _err = (go._internal.time.Time__preadn._preadn(_fd, _buf, (-22 : go.GoInt)) : go.Error);
                if (((_err != null) || (go._internal.time.Time__get4._get4(_buf) != (101010256 : go.GoInt)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L419"
                    {
                        final __ret__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("corrupt zip file " : go.GoString) + _zipfile?.__copy__() : go.GoString)?.__copy__()) };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            var _n = (go._internal.time.Time__get2._get2((_buf.__slice__((10 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt);
            var _size = (go._internal.time.Time__get4._get4((_buf.__slice__((12 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt);
            var _off = (go._internal.time.Time__get4._get4((_buf.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt);
            _buf = (new go.Slice<go.GoUInt8>((_size : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L426"
            {
                var _err = (go._internal.time.Time__preadn._preadn(_fd, _buf, _off) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L427"
                    {
                        final __ret__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("corrupt zip file " : go.GoString) + _zipfile?.__copy__() : go.GoString)?.__copy__()) };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L430"
            {
                var _i = (0 : go.GoInt);
                while ((_i < _n : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L454"
                    if (go._internal.time.Time__get4._get4(_buf) != ((33639248 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L455"
                        break;
                    };
var _meth = (go._internal.time.Time__get2._get2((_buf.__slice__((10 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt);
var _size = (go._internal.time.Time__get4._get4((_buf.__slice__((24 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt);
var _namelen = (go._internal.time.Time__get2._get2((_buf.__slice__((28 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt);
var _xlen = (go._internal.time.Time__get2._get2((_buf.__slice__((30 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt);
var _fclen = (go._internal.time.Time__get2._get2((_buf.__slice__((32 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt);
var _off = (go._internal.time.Time__get4._get4((_buf.__slice__((42 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoInt);
var _zname = (_buf.__slice__((46 : go.GoInt), ((46 : go.GoInt) + _namelen : go.GoInt)) : go.Slice<go.GoUInt8>);
_buf = (_buf.__slice__(((((46 : go.GoInt) + _namelen : go.GoInt) + _xlen : go.GoInt) + _fclen : go.GoInt)) : go.Slice<go.GoUInt8>);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L465"
                    if ((_zname : go.GoString) != (_name)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L466"
                        {
                            _i++;
                            continue;
                        };
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L468"
                    if (_meth != ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L469"
                        {
                            final __ret__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((((("unsupported compression for " : go.GoString) + _name.__copy__() : go.GoString) + (" in " : go.GoString).__copy__() : go.GoString) + _zipfile.__copy__() : go.GoString).__copy__()) };
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
_buf = (new go.Slice<go.GoUInt8>(((30 : go.GoInt) + _namelen : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L489"
                    {
                        var _err = (go._internal.time.Time__preadn._preadn(_fd, _buf, _off) : go.Error);
                        if (((((_err != null || go._internal.time.Time__get4._get4(_buf) != ((67324752 : go.GoInt)) : Bool) || go._internal.time.Time__get2._get2((_buf.__slice__((8 : go.GoInt)) : go.Slice<go.GoUInt8>)) != (_meth) : Bool) || go._internal.time.Time__get2._get2((_buf.__slice__((26 : go.GoInt)) : go.Slice<go.GoUInt8>)) != (_namelen) : Bool) || (((_buf.__slice__((30 : go.GoInt), ((30 : go.GoInt) + _namelen : go.GoInt)) : go.Slice<go.GoUInt8>) : go.GoString) != _name) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L494"
                            {
                                final __ret__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("corrupt zip file " : go.GoString) + _zipfile.__copy__() : go.GoString).__copy__()) };
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return __ret__;
                            };
                        };
                    };
_xlen = go._internal.time.Time__get2._get2((_buf.__slice__((28 : go.GoInt)) : go.Slice<go.GoUInt8>));
_buf = (new go.Slice<go.GoUInt8>((_size : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L499"
                    {
                        var _err = (go._internal.time.Time__preadn._preadn(_fd, _buf, (((_off + (30 : go.GoInt) : go.GoInt) + _namelen : go.GoInt) + _xlen : go.GoInt)) : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L500"
                            {
                                final __ret__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.errors.Errors_new_.new_((("corrupt zip file " : go.GoString) + _zipfile.__copy__() : go.GoString).__copy__()) };
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return __ret__;
                            };
                        };
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L503"
                    {
                        final __ret__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : _buf, _1 : (null : go.Error) };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L506"
            {
                final __ret__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : go.Go.asInterface((new go.GoUIntptr(2) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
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
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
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
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
            };
        };
    }
