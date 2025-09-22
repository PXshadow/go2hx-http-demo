package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function newWriterSize(_w:go._internal.io.Io_writer.Writer, _size:go.GoInt):go.Ref<go._internal.bufio.Bufio_writer.Writer> {
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _w;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })) : go.Ref<go._internal.bufio.Bufio_writer.Writer>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>), _1 : false };
        }, _b = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L592"
        if ((_ok && (((@:checkr _b ?? throw "null pointer dereference")._buf.length) >= _size : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L593"
            return _b;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L595"
        if ((_size <= (0 : go.GoInt) : Bool)) {
            _size = (4096 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L598"
        return (go.Go.setRef(({ _buf : (new go.Slice<go.GoUInt8>((_size : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), _wr : _w } : go._internal.bufio.Bufio_writer.Writer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })) : go.Ref<go._internal.bufio.Bufio_writer.Writer>);
    }
