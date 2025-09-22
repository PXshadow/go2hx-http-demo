package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:keep @:allow(go._internal.net.textproto.Textproto.Pipeline_asInterface) class Pipeline_static_extension {
    @:keep
    @:tdfield
    static public function endResponse( _p:go.Ref<go._internal.net.textproto.Textproto_pipeline.Pipeline>, _id:go.GoUInt):Void {
        @:recv var _p:go.Ref<go._internal.net.textproto.Textproto_pipeline.Pipeline> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L65"
        (@:checkr _p ?? throw "null pointer dereference")._response.end(_id);
    }
    @:keep
    @:tdfield
    static public function startResponse( _p:go.Ref<go._internal.net.textproto.Textproto_pipeline.Pipeline>, _id:go.GoUInt):Void {
        @:recv var _p:go.Ref<go._internal.net.textproto.Textproto_pipeline.Pipeline> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L59"
        (@:checkr _p ?? throw "null pointer dereference")._response.start(_id);
    }
    @:keep
    @:tdfield
    static public function endRequest( _p:go.Ref<go._internal.net.textproto.Textproto_pipeline.Pipeline>, _id:go.GoUInt):Void {
        @:recv var _p:go.Ref<go._internal.net.textproto.Textproto_pipeline.Pipeline> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L53"
        (@:checkr _p ?? throw "null pointer dereference")._request.end(_id);
    }
    @:keep
    @:tdfield
    static public function startRequest( _p:go.Ref<go._internal.net.textproto.Textproto_pipeline.Pipeline>, _id:go.GoUInt):Void {
        @:recv var _p:go.Ref<go._internal.net.textproto.Textproto_pipeline.Pipeline> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L47"
        (@:checkr _p ?? throw "null pointer dereference")._request.start(_id);
    }
    @:keep
    @:tdfield
    static public function next( _p:go.Ref<go._internal.net.textproto.Textproto_pipeline.Pipeline>):go.GoUInt {
        @:recv var _p:go.Ref<go._internal.net.textproto.Textproto_pipeline.Pipeline> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L37"
        (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
        var _id = ((@:checkr _p ?? throw "null pointer dereference")._id : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L39"
        (@:checkr _p ?? throw "null pointer dereference")._id++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L40"
        (@:checkr _p ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/pipeline.go#L41"
        return _id;
    }
}
