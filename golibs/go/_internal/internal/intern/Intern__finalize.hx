package go._internal.internal.intern;
import go._internal.internal.godebug.Godebug;
import go._internal.runtime.Runtime;
function _finalize(_v:go.Ref<go._internal.internal.intern.Intern_value.Value>):Void {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L127"
            go._internal.internal.intern.Intern__mu._mu.lock();
            {
                final __f__ = go._internal.internal.intern.Intern__mu._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L129"
            if ((@:checkr _v ?? throw "null pointer dereference")._resurrected) {
                (@:checkr _v ?? throw "null pointer dereference")._resurrected = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L133"
                go._internal.runtime.Runtime_setfinalizer.setFinalizer(new go.AnyInterface(go.Go.asInterface(_v, _internal.gotype.Gotype___type__godot_internaldotinternaldotinterndotintern_valuedotvalue.__type__godot_internaldotinternaldotinterndotIntern_valuedotValue), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotinterndotintern_valuedotvalue.__type__godot_internaldotinternaldotinterndotIntern_valuedotValue }))), new go.AnyInterface(go._internal.internal.intern.Intern__finalize._finalize, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotinterndotintern_valuedotvalue.__type__godot_internaldotinternaldotinterndotIntern_valuedotValue })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }))));
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L134"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L136"
            if (go._internal.internal.intern.Intern__valmap._valMap != null) go._internal.internal.intern.Intern__valmap._valMap.__remove__(go._internal.internal.intern.Intern__keyfor._keyFor((@:checkr _v ?? throw "null pointer dereference")._cmpVal));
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
