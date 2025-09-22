package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function newReader(_r:go._internal.io.Io_reader.Reader, _t:_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer):go.Ref<_internal.golangdotorg.x.text.transform.Transform_reader.Reader> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L135"
        _t.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L136"
        return (go.Go.setRef(({ _r : _r, _t : _t, _dst : (new go.Slice<go.GoUInt8>((4096 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), _src : (new go.Slice<go.GoUInt8>((4096 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>) } : _internal.golangdotorg.x.text.transform.Transform_reader.Reader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdottransformdottransform_readerdotreader.__type___internaldotgolangdotorgdotxdottextdottransformdotTransform_readerdotReader })) : go.Ref<_internal.golangdotorg.x.text.transform.Transform_reader.Reader>);
    }
