package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
class T_paragraph_asInterface {
    @:keep
    public dynamic function _getReordering(_linebreaks:go.Slice<go.GoInt>):go.Slice<go.GoInt> return @:_0 __self__.value._getReordering(_linebreaks);
    @:keep
    public dynamic function _getLevels(_linebreaks:go.Slice<go.GoInt>):go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level> return @:_0 __self__.value._getLevels(_linebreaks);
    @:keep
    public dynamic function _assignLevelsToCharactersRemovedByX9():Void @:_0 __self__.value._assignLevelsToCharactersRemovedByX9();
    @:keep
    public dynamic function _determineIsolatingRunSequences():go.Slice<go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence>> return @:_0 __self__.value._determineIsolatingRunSequences();
    @:keep
    public dynamic function _determineLevelRuns():go.Slice<go.Slice<go.GoInt>> return @:_0 __self__.value._determineLevelRuns();
    @:keep
    public dynamic function _isolatingRunSequence(_indexes:go.Slice<go.GoInt>):go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_isolatingrunsequence.T_isolatingRunSequence> return @:_0 __self__.value._isolatingRunSequence(_indexes);
    @:keep
    public dynamic function _determineExplicitEmbeddingLevels():Void @:_0 __self__.value._determineExplicitEmbeddingLevels();
    @:keep
    public dynamic function _determineParagraphEmbeddingLevel(_start:go.GoInt, _end:go.GoInt):_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level return @:_0 __self__.value._determineParagraphEmbeddingLevel(_start, _end);
    @:keep
    public dynamic function _determineMatchingIsolates():Void @:_0 __self__.value._determineMatchingIsolates();
    @:keep
    public dynamic function _run():Void @:_0 __self__.value._run();
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraphpointer.T_paragraphPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
