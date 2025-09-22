package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function _growSlice(_b:go.Slice<go.GoUInt8>, _n:go.GoInt):go.Slice<go.GoUInt8> {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L231"
                        if (({
                            final value = ({
                                final r = go.Go.recover_exception;
                                go.Go.recover_exception = null;
                                r;
                            });
                            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                        })) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L232"
                            throw ({
                                final __t__ = go._internal.bytes.Bytes_errtoolarge.errTooLarge;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            });
                        };
                    };
                    a();
                }) });
            };
            var _c = ((_b.length) + _n : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L244"
            if ((_c < ((2 : go.GoInt) * _b.capacity : go.GoInt) : Bool)) {
                _c = ((2 : go.GoInt) * _b.capacity : go.GoInt);
            };
            var _b2 = ((null : go.Slice<go.GoUInt8>).__append__(...((new go.Slice<go.GoUInt8>((_c : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L250"
            _b2.__copyTo__(_b);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L251"
            {
                final __ret__:go.Slice<go.GoUInt8> = (_b2.__slice__(0, (_b.length)) : go.Slice<go.GoUInt8>);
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
                return (null : go.Slice<go.GoUInt8>);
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
                return (null : go.Slice<go.GoUInt8>);
            };
        };
    }
