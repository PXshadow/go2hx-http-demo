package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function bytes(_t:_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer, _b:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoInt; var _2 : go.Error; } {
        var _result = (null : go.Slice<go.GoUInt8>), _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L678"
        return _internal.golangdotorg.x.text.transform.Transform__doappend._doAppend(_t, (0 : go.GoInt), (new go.Slice<go.GoUInt8>((_b.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), _b);
    }
