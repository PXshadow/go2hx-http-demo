package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function append(_t:_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoInt; var _2 : go.Error; } {
        var _result = (null : go.Slice<go.GoUInt8>), _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L684"
        if ((_dst.length) == (_dst.capacity)) {
            var _n = ((_src.length) + (_dst.length) : go.GoInt);
            var _b = (new go.Slice<go.GoUInt8>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            _dst = (_b.__slice__(0, _b.__copyTo__(_dst)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L689"
        return _internal.golangdotorg.x.text.transform.Transform__doappend._doAppend(_t, (_dst.length), (_dst.__slice__(0, _dst.capacity) : go.Slice<go.GoUInt8>), _src);
    }
