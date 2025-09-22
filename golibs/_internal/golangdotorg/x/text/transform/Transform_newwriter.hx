package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function newWriter(_w:go._internal.io.Io_writer.Writer, _t:_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer):go.Ref<_internal.golangdotorg.x.text.transform.Transform_writer.Writer> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L222"
        _t.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L223"
        return (go.Go.setRef(({ _w : _w, _t : _t, _dst : (new go.Slice<go.GoUInt8>((4096 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), _src : (new go.Slice<go.GoUInt8>((4096 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>) } : _internal.golangdotorg.x.text.transform.Transform_writer.Writer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdottransformdottransform_writerdotwriter.__type___internaldotgolangdotorgdotxdottextdottransformdotTransform_writerdotWriter })) : go.Ref<_internal.golangdotorg.x.text.transform.Transform_writer.Writer>);
    }
