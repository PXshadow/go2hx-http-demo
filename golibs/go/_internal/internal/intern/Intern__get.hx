package go._internal.internal.intern;
import go._internal.internal.godebug.Godebug;
import go._internal.runtime.Runtime;
function _get(_k:go._internal.internal.intern.Intern_t_key.T_key):go.Ref<go._internal.internal.intern.Intern_value.Value> {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L101"
            go._internal.internal.intern.Intern__mu._mu.lock();
            {
                final __f__ = go._internal.internal.intern.Intern__mu._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _v:go.Ref<go._internal.internal.intern.Intern_value.Value> = (null : go.Ref<go._internal.internal.intern.Intern_value.Value>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L105"
            if (go._internal.internal.intern.Intern__valsafe._valSafe != null) {
                _v = (go._internal.internal.intern.Intern__valsafe._valSafe[_k] ?? (null : go.Ref<go._internal.internal.intern.Intern_value.Value>));
            } else {
                var __tmp__ = (go._internal.internal.intern.Intern__valmap._valMap != null && go._internal.internal.intern.Intern__valmap._valMap.__exists__(_k?.__copy__()) ? { _0 : go._internal.internal.intern.Intern__valmap._valMap[_k?.__copy__()], _1 : true } : { _0 : new go.GoUIntptr(0), _1 : false }), _addr:go.GoUIntptr = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    _v = ((new go.AnyInterface(_addr, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Ref<go._internal.internal.intern.Intern_value.Value>);
                    (@:checkr _v ?? throw "null pointer dereference")._resurrected = true;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L111"
            if (({
                final value = _v;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L112"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _v;
                };
            };
            _v = _k.value();
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L115"
            if (go._internal.internal.intern.Intern__valsafe._valSafe != null) {
                go._internal.internal.intern.Intern__valsafe._valSafe[_k] = _v;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L120"
                go._internal.runtime.Runtime_setfinalizer.setFinalizer(new go.AnyInterface(go.Go.asInterface(_v, _internal.gotype.Gotype___type__godot_internaldotinternaldotinterndotintern_valuedotvalue.__type__godot_internaldotinternaldotinterndotIntern_valuedotValue), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotinterndotintern_valuedotvalue.__type__godot_internaldotinternaldotinterndotIntern_valuedotValue }))), new go.AnyInterface(go._internal.internal.intern.Intern__finalize._finalize, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotinterndotintern_valuedotvalue.__type__godot_internaldotinternaldotinterndotIntern_valuedotValue })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }))));
                go._internal.internal.intern.Intern__valmap._valMap[_k] = (new go.GoUIntptr((new go.AnyInterface(_v, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer)) : go.GoUIntptr);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L123"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return _v;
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
                return (null : go.Ref<go._internal.internal.intern.Intern_value.Value>);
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
                return (null : go.Ref<go._internal.internal.intern.Intern_value.Value>);
            };
        };
    }
