package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function newReaderSize(_rd:go._internal.io.Io_reader.Reader, _size:go.GoInt):go.Ref<go._internal.bufio.Bufio_reader.Reader> {
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _rd;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader })) : go.Ref<go._internal.bufio.Bufio_reader.Reader>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>), _1 : false };
        }, _b = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L50"
        if ((_ok && (((@:checkr _b ?? throw "null pointer dereference")._buf.length) >= _size : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L51"
            return _b;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L53"
        if ((_size < (16 : go.GoInt) : Bool)) {
            _size = (16 : go.GoInt);
        };
        var _r = (go.Go.setRef(({} : go._internal.bufio.Bufio_reader.Reader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader })) : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L57"
        _r._reset((new go.Slice<go.GoUInt8>((_size : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), _rd);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/bufio.go#L58"
        return _r;
    }
