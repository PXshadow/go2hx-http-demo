package text.transform;
/**
    * ErrShortDst means that the destination buffer was too short to
    * receive all of the transformed bytes.
    
    
**/
var errShortDst(get, set) : go.Error;
private function get_errShortDst():go.Error return _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst;
private function set_errShortDst(v:go.Error):go.Error {
    _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst = v;
    return v;
}
/**
    * ErrShortSrc means that the source buffer has insufficient data to
    * complete the transformation.
    
    
**/
var errShortSrc(get, set) : go.Error;
private function get_errShortSrc():go.Error return _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
private function set_errShortSrc(v:go.Error):go.Error {
    _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc = v;
    return v;
}
/**
    * ErrEndOfSpan means that the input and output (the transformed input)
    * are not identical.
    
    
**/
var errEndOfSpan(get, set) : go.Error;
private function get_errEndOfSpan():go.Error return _internal.golangdotorg.x.text.transform.Transform_errendofspan.errEndOfSpan;
private function set_errEndOfSpan(v:go.Error):go.Error {
    _internal.golangdotorg.x.text.transform.Transform_errendofspan.errEndOfSpan = v;
    return v;
}
/**
    * Discard is a Transformer for which all Transform calls succeed
    * by consuming all bytes and writing nothing.
    
    
**/
var discard(get, set) : Transformer;
private function get_discard():Transformer return _internal.golangdotorg.x.text.transform.Transform_discard.discard;
private function set_discard(v:Transformer):_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer {
    _internal.golangdotorg.x.text.transform.Transform_discard.discard = v;
    return v;
}
/**
    * Nop is a SpanningTransformer that copies src to dst.
    
    
**/
var nop(get, set) : SpanningTransformer;
private function get_nop():SpanningTransformer return _internal.golangdotorg.x.text.transform.Transform_nop.nop;
private function set_nop(v:SpanningTransformer):_internal.golangdotorg.x.text.transform.Transform_spanningtransformer.SpanningTransformer {
    _internal.golangdotorg.x.text.transform.Transform_nop.nop = v;
    return v;
}
/**
    * Transformer transforms bytes.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/transform/#Transformer
**/
@:eager typedef Transformer = _internal.golangdotorg.x.text.transform.Transform_transformer.Transformer;
/**
    * SpanningTransformer extends the Transformer interface with a Span method
    * that determines how much of the input already conforms to the Transformer.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/transform/#SpanningTransformer
**/
@:eager typedef SpanningTransformer = _internal.golangdotorg.x.text.transform.Transform_spanningtransformer.SpanningTransformer;
/**
    * NopResetter can be embedded by implementations of Transformer to add a nop
    * Reset method.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/transform/#NopResetter
**/
@:eager typedef NopResetter = _internal.golangdotorg.x.text.transform.Transform_nopresetter.NopResetter;
/**
    * Reader wraps another io.Reader by transforming the bytes read.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/transform/#Reader
**/
@:eager typedef Reader = _internal.golangdotorg.x.text.transform.Transform_reader.Reader;
/**
    * Writer wraps another io.Writer by transforming the bytes read.
    * The user needs to call Close to flush unwritten bytes that may
    * be buffered.
    
    
    * @see https://pkg.go.dev/angdotorg/x/text/transform/#Writer
**/
@:eager typedef Writer = _internal.golangdotorg.x.text.transform.Transform_writer.Writer;
@:eager typedef NopResetter_asInterface = _internal.golangdotorg.x.text.transform.Transform_nopresetter_asinterface.NopResetter_asInterface;
@:eager typedef NopResetterPointer = _internal.golangdotorg.x.text.transform.Transform_nopresetterpointer.NopResetterPointer;
@:eager typedef Reader_asInterface = _internal.golangdotorg.x.text.transform.Transform_reader_asinterface.Reader_asInterface;
@:eager typedef ReaderPointer = _internal.golangdotorg.x.text.transform.Transform_readerpointer.ReaderPointer;
@:eager typedef Writer_asInterface = _internal.golangdotorg.x.text.transform.Transform_writer_asinterface.Writer_asInterface;
@:eager typedef WriterPointer = _internal.golangdotorg.x.text.transform.Transform_writerpointer.WriterPointer;
@:eager typedef NopResetterPointer_asInterface = _internal.golangdotorg.x.text.transform.Transform_nopresetterpointer_asinterface.NopResetterPointer_asInterface;
@:eager typedef NopResetterPointerPointer = _internal.golangdotorg.x.text.transform.Transform_nopresetterpointerpointer.NopResetterPointerPointer;
@:eager typedef ReaderPointer_asInterface = _internal.golangdotorg.x.text.transform.Transform_readerpointer_asinterface.ReaderPointer_asInterface;
@:eager typedef ReaderPointerPointer = _internal.golangdotorg.x.text.transform.Transform_readerpointerpointer.ReaderPointerPointer;
@:eager typedef WriterPointer_asInterface = _internal.golangdotorg.x.text.transform.Transform_writerpointer_asinterface.WriterPointer_asInterface;
@:eager typedef WriterPointerPointer = _internal.golangdotorg.x.text.transform.Transform_writerpointerpointer.WriterPointerPointer;
/**
    * Package transform provides reader and writer wrappers that transform the
    * bytes passing through as well as various transformations. Example
    * transformations provided by other packages include normalization and
    * conversion between character sets.
**/
class Transform {
    /**
        * NewReader returns a new Reader that wraps r by transforming the bytes read
        * via t. It calls Reset on t.
        * @see https://pkg.go.dev/angdotorg/x/text/transform/#NewReader
    **/
    static public inline function newReader(_r:go._internal.io.Io_reader.Reader, _t:Transformer):go.Ref<_internal.golangdotorg.x.text.transform.Transform_reader.Reader> return _internal.golangdotorg.x.text.transform.Transform_newreader.newReader(_r, _t);
    /**
        * NewWriter returns a new Writer that wraps w by transforming the bytes written
        * via t. It calls Reset on t.
        * @see https://pkg.go.dev/angdotorg/x/text/transform/#NewWriter
    **/
    static public inline function newWriter(_w:go._internal.io.Io_writer.Writer, _t:Transformer):go.Ref<_internal.golangdotorg.x.text.transform.Transform_writer.Writer> return _internal.golangdotorg.x.text.transform.Transform_newwriter.newWriter(_w, _t);
    /**
        * Chain returns a Transformer that applies t in sequence.
        * @see https://pkg.go.dev/angdotorg/x/text/transform/#Chain
    **/
    static public inline function chain(_t:haxe.Rest<Transformer>):_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer return _internal.golangdotorg.x.text.transform.Transform_chain.chain(...[for (i in _t) i]);
    /**
        * Deprecated: Use runes.Remove instead.
        * @see https://pkg.go.dev/angdotorg/x/text/transform/#RemoveFunc
    **/
    static public inline function removeFunc(_f:go.GoInt32 -> Bool):_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer return _internal.golangdotorg.x.text.transform.Transform_removefunc.removeFunc(_f);
    /**
        * String returns a string with the result of converting s[:n] using t, where
        * n <= len(s). If err == nil, n will be len(s). It calls Reset on t.
        * @see https://pkg.go.dev/angdotorg/x/text/transform/#String
    **/
    static public inline function string(_t:Transformer, _s:go.GoString):{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.Error; } return _internal.golangdotorg.x.text.transform.Transform_string.string(_t, _s);
    /**
        * Bytes returns a new byte slice with the result of converting b[:n] using t,
        * where n <= len(b). If err == nil, n will be len(b). It calls Reset on t.
        * @see https://pkg.go.dev/angdotorg/x/text/transform/#Bytes
    **/
    static public inline function bytes(_t:Transformer, _b:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoInt; var _2 : go.Error; } return _internal.golangdotorg.x.text.transform.Transform_bytes.bytes(_t, _b);
    /**
        * Append appends the result of converting src[:n] using t to dst, where
        * n <= len(src), If err == nil, n will be len(src). It calls Reset on t.
        * @see https://pkg.go.dev/angdotorg/x/text/transform/#Append
    **/
    static public inline function append(_t:Transformer, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoInt; var _2 : go.Error; } return _internal.golangdotorg.x.text.transform.Transform_append.append(_t, _dst, _src);
}
