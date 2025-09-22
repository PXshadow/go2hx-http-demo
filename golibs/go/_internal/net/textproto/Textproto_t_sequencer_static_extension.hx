package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:keep @:allow(go._internal.net.textproto.Textproto.T_sequencer_asInterface) class T_sequencer_static_extension {
    @:keep
    @:tdfield
    static public function end( _s:go.Ref<go._internal.net.textproto.Textproto_t_sequencer.T_sequencer>, _id:go.GoUInt):Void {
        @:recv var _s:go.Ref<go._internal.net.textproto.Textproto_t_sequencer.T_sequencer> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L100"
        (@:checkr _s ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L101"
        if ((@:checkr _s ?? throw "null pointer dereference")._id != (_id)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L102"
            (@:checkr _s ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L103"
            throw new go.AnyInterface(("out of sync" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L105"
        _id++;
        (@:checkr _s ?? throw "null pointer dereference")._id = _id;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L107"
        if ((@:checkr _s ?? throw "null pointer dereference")._wait == null) {
            (@:checkr _s ?? throw "null pointer dereference")._wait = (({
                final x = new go.GoMap.GoIntMap<go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27>>();
                x.__defaultValue__ = () -> (null : go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27>);
                {};
                x;
            } : go.GoMap<go.GoUInt, go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27>>) : go.GoMap<go.GoUInt, go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27>>);
        };
        var __tmp__ = ((@:checkr _s ?? throw "null pointer dereference")._wait != null && (@:checkr _s ?? throw "null pointer dereference")._wait.__exists__(_id) ? { _0 : (@:checkr _s ?? throw "null pointer dereference")._wait[_id], _1 : true } : { _0 : (null : go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27>), _1 : false }), _c:go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27> = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L111"
        if (_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L112"
            if ((@:checkr _s ?? throw "null pointer dereference")._wait != null) (@:checkr _s ?? throw "null pointer dereference")._wait.__remove__(_id);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L114"
        (@:checkr _s ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L115"
        if (_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L116"
            if (_c != null) _c.__close__();
        };
    }
    @:keep
    @:tdfield
    static public function start( _s:go.Ref<go._internal.net.textproto.Textproto_t_sequencer.T_sequencer>, _id:go.GoUInt):Void {
        @:recv var _s:go.Ref<go._internal.net.textproto.Textproto_t_sequencer.T_sequencer> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L82"
        (@:checkr _s ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L83"
        if ((@:checkr _s ?? throw "null pointer dereference")._id == (_id)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L84"
            (@:checkr _s ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L85"
            return;
        };
        var _c = (new go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27>(0, () -> ({  } : go._internal.net.textproto.Textproto_t__struct_27.T__struct_27)) : go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L88"
        if ((@:checkr _s ?? throw "null pointer dereference")._wait == null) {
            (@:checkr _s ?? throw "null pointer dereference")._wait = (({
                final x = new go.GoMap.GoIntMap<go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27>>();
                x.__defaultValue__ = () -> (null : go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27>);
                {};
                x;
            } : go.GoMap<go.GoUInt, go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27>>) : go.GoMap<go.GoUInt, go.Chan<go._internal.net.textproto.Textproto_t__struct_27.T__struct_27>>);
        };
        (@:checkr _s ?? throw "null pointer dereference")._wait[_id] = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L92"
        (@:checkr _s ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L93"
        _c.__get__();
    }
}
