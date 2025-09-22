package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:keep @:allow(go._internal.net.textproto.Textproto.Writer_asInterface) class Writer_static_extension {
    @:keep
    @:tdfield
    static public function _closeDot( _w:go.Ref<go._internal.net.textproto.Textproto_writer.Writer>):Void {
        @:recv var _w:go.Ref<go._internal.net.textproto.Textproto_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L50"
        if (({
            final value = (@:checkr _w ?? throw "null pointer dereference")._dot;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L51"
            (@:checkr _w ?? throw "null pointer dereference")._dot.close();
        };
    }
    @:keep
    @:tdfield
    static public function dotWriter( _w:go.Ref<go._internal.net.textproto.Textproto_writer.Writer>):go._internal.io.Io_writecloser.WriteCloser {
        @:recv var _w:go.Ref<go._internal.net.textproto.Textproto_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L44"
        _w._closeDot();
        (@:checkr _w ?? throw "null pointer dereference")._dot = (go.Go.setRef(({ _w : _w } : go._internal.net.textproto.Textproto_t_dotwriter.T_dotWriter), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_t_dotwriterdott_dotwriter.__type__godot_internaldotnetdottextprotodotTextproto_t_dotwriterdotT_dotWriter })) : go.Ref<go._internal.net.textproto.Textproto_t_dotwriter.T_dotWriter>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L46"
        return go.Go.asInterface((@:checkr _w ?? throw "null pointer dereference")._dot, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_t_dotwriterdott_dotwriter.__type__godot_internaldotnetdottextprotodotTextproto_t_dotwriterdotT_dotWriter }));
    }
    @:keep
    @:tdfield
    static public function printfLine( _w:go.Ref<go._internal.net.textproto.Textproto_writer.Writer>, _format:go.GoString, _args:haxe.Rest<go.AnyInterface>):go.Error {
        var _args = new go.Slice<go.AnyInterface>(_args.length, 0, ..._args);
        @:recv var _w:go.Ref<go._internal.net.textproto.Textproto_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L30"
        _w._closeDot();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L31"
        go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((@:checkr _w ?? throw "null pointer dereference").w, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })), _format?.__copy__(), ...(_args : Array<go.AnyInterface>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L32"
        (@:checkr _w ?? throw "null pointer dereference").w.write(go._internal.net.textproto.Textproto__crnl._crnl);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L33"
        return (@:checkr _w ?? throw "null pointer dereference").w.flush();
    }
}
