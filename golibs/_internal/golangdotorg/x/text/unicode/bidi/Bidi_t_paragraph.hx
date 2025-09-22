package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:structInit @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph_static_extension.T_paragraph_static_extension) @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph_static_extension.T_paragraph_static_extension) class T_paragraph {
    public var _initialTypes : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_> = (null : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>);
    public var _pairTypes : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType> = (null : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType>);
    public var _pairValues : go.Slice<go.GoInt32> = (null : go.Slice<go.GoInt32>);
    public var _embeddingLevel : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level = ((0 : go.GoInt8) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
    public var _resultTypes : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_> = (null : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>);
    public var _resultLevels : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level> = (null : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>);
    public var _matchingPDI : go.Slice<go.GoInt> = (null : go.Slice<go.GoInt>);
    public var _matchingIsolateInitiator : go.Slice<go.GoInt> = (null : go.Slice<go.GoInt>);
    public function new(?_initialTypes:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>, ?_pairTypes:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType>, ?_pairValues:go.Slice<go.GoInt32>, ?_embeddingLevel:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level, ?_resultTypes:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>, ?_resultLevels:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level>, ?_matchingPDI:go.Slice<go.GoInt>, ?_matchingIsolateInitiator:go.Slice<go.GoInt>) {
        if (_initialTypes != null) this._initialTypes = _initialTypes;
        if (_pairTypes != null) this._pairTypes = _pairTypes;
        if (_pairValues != null) this._pairValues = _pairValues;
        if (_embeddingLevel != null) this._embeddingLevel = _embeddingLevel;
        if (_resultTypes != null) this._resultTypes = _resultTypes;
        if (_resultLevels != null) this._resultLevels = _resultLevels;
        if (_matchingPDI != null) this._matchingPDI = _matchingPDI;
        if (_matchingIsolateInitiator != null) this._matchingIsolateInitiator = _matchingIsolateInitiator;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_initialTypes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_class_dotclass_.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_class_dotClass_ }) }, optional : false }, { name : "_pairTypes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_t_brackettypedott_brackettype.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_t_brackettypedotT_bracketType }) }, optional : false }, { name : "_pairValues", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }) }, optional : false }, { name : "_embeddingLevel", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_t_leveldott_level.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_t_leveldotT_level }, optional : false }, { name : "_resultTypes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_class_dotclass_.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_class_dotClass_ }) }, optional : false }, { name : "_resultLevels", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_t_leveldott_level.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_t_leveldotT_level }) }, optional : false }, { name : "_matchingPDI", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }, optional : false }, { name : "_matchingIsolateInitiator", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_paragraph(_initialTypes, _pairTypes, _pairValues, _embeddingLevel, _resultTypes, _resultLevels, _matchingPDI, _matchingIsolateInitiator);
    }
}
