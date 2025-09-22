package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
@:keep class SpanningTransformer_static_extension {
    @:interfacetypeffun
    static public function span(t:_internal.golangdotorg.x.text.transform.Transform_spanningtransformer.SpanningTransformer, _src:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Error; } return t.span(_src, _atEOF);
}
