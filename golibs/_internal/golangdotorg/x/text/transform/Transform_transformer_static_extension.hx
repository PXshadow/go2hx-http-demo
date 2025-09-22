package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
@:keep class Transformer_static_extension {
    @:interfacetypeffun
    static public function reset(t:_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer):Void t.reset();
    @:interfacetypeffun
    static public function transform(t:_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return t.transform(_dst, _src, _atEOF);
}
