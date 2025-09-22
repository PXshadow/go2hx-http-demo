package go._internal.net.http.httptrace;
import go._internal.context.Context;
import go._internal.reflect.Reflect;
@:keep @:allow(go._internal.net.http.httptrace.Httptrace.ClientTrace_asInterface) class ClientTrace_static_extension {
    @:keep
    @:tdfield
    static public function _hasNetHooks( _t:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L230"
        if (({
            final value = _t;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L231"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L233"
        return ((((@:checkr _t ?? throw "null pointer dereference").dNSStart != null || (@:checkr _t ?? throw "null pointer dereference").dNSDone != null : Bool) || (@:checkr _t ?? throw "null pointer dereference").connectStart != null : Bool) || ((@:checkr _t ?? throw "null pointer dereference").connectDone != null) : Bool);
    }
    @:keep
    @:tdfield
    static public function _compose( _t:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>, _old:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):Void {
        @:recv var _t:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L176"
        if (({
            final value = _old;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L177"
            return;
        };
        var _tv = (go._internal.reflect.Reflect_valueof.valueOf(new go.AnyInterface(go.Go.asInterface(_t, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_clienttracedotclienttrace.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_clienttracedotClientTrace), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_clienttracedotclienttrace.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_clienttracedotClientTrace })))).elem()?.__copy__() : go._internal.reflect.Reflect_value.Value);
        var _ov = (go._internal.reflect.Reflect_valueof.valueOf(new go.AnyInterface(go.Go.asInterface(_old, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_clienttracedotclienttrace.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_clienttracedotClientTrace), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttptracedothttptrace_clienttracedotclienttrace.__type__godot_internaldotnetdothttpdothttptracedotHttptrace_clienttracedotClientTrace })))).elem()?.__copy__() : go._internal.reflect.Reflect_value.Value);
        var _structType = (_tv.type() : go._internal.reflect.Reflect_type_.Type_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L182"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _structType.numField() : Bool)) {
                var _tf = (_tv.field(_i).__copy__() : go._internal.reflect.Reflect_value.Value);
var _hookType = (_tf.type() : go._internal.reflect.Reflect_type_.Type_);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L185"
                if (_hookType.kind() != ((19u32 : go._internal.reflect.Reflect_kind.Kind))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L186"
                    {
                        _i++;
                        continue;
                    };
                };
var _of = (_ov.field(_i).__copy__() : go._internal.reflect.Reflect_value.Value);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L189"
                if (_of.isNil()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L190"
                    {
                        _i++;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L192"
                if (_tf.isNil()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L193"
                    _tf.set(_of.__copy__());
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L194"
                    {
                        _i++;
                        continue;
                    };
                };
var _tfCopy = (go._internal.reflect.Reflect_valueof.valueOf(_tf.interface_()).__copy__() : go._internal.reflect.Reflect_value.Value);
var _newFunc = (go._internal.reflect.Reflect_makefunc.makeFunc(_hookType, function(_args:go.Slice<go._internal.reflect.Reflect_value.Value>):go.Slice<go._internal.reflect.Reflect_value.Value> {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L203"
                    _tfCopy.call(_args);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L204"
                    return _of.call(_args);
                }).__copy__() : go._internal.reflect.Reflect_value.Value);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/httptrace/trace.go#L206"
                _tv.field(_i).set(_newFunc.__copy__());
                _i++;
            };
        };
    }
}
