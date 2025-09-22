package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
function newChunkedReader(_r:go._internal.io.Io_reader.Reader):go._internal.io.Io_reader.Reader {
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _r;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader })) : go.Ref<go._internal.bufio.Bufio_reader.Reader>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>), _1 : false };
        }, _br = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L31"
        if (!_ok) {
            _br = go._internal.bufio.Bufio_newreader.newReader(_r);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L34"
        return go.Go.asInterface((go.Go.setRef(({ _r : _br } : go._internal.net.http.internal.Internal_t_chunkedreader.T_chunkedReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdotinternaldotinternal_t_chunkedreaderdott_chunkedreader.__type__godot_internaldotnetdothttpdotinternaldotInternal_t_chunkedreaderdotT_chunkedReader })) : go.Ref<go._internal.net.http.internal.Internal_t_chunkedreader.T_chunkedReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdotinternaldotinternal_t_chunkedreaderdott_chunkedreader.__type__godot_internaldotnetdothttpdotinternaldotInternal_t_chunkedreaderdotT_chunkedReader }));
    }
