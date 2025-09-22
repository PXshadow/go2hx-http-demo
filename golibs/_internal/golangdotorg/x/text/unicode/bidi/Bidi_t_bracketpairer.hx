package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:structInit @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer_static_extension.T_bracketPairer_static_extension) @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer_static_extension.T_bracketPairer_static_extension) class T_bracketPairer {
    public var _sos : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ = ((0 : go.GoUInt) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
    public var _openers : go.Ref<go._internal.container.list.List_list.List> = (null : go.Ref<go._internal.container.list.List_list.List>);
    public var _pairPositions : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairs.T_bracketPairs = (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairs.T_bracketPairs(0, 0) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairs.T_bracketPairs);
    public var _codesIsolatedRun : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_> = (null : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>);
    public var _indexes : go.Slice<go.GoInt> = (null : go.Slice<go.GoInt>);
    public function new(?_sos:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_, ?_openers:go.Ref<go._internal.container.list.List_list.List>, ?_pairPositions:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairs.T_bracketPairs, ?_codesIsolatedRun:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>, ?_indexes:go.Slice<go.GoInt>) {
        if (_sos != null) this._sos = _sos;
        if (_openers != null) this._openers = _openers;
        if (_pairPositions != null) this._pairPositions = _pairPositions;
        if (_codesIsolatedRun != null) this._codesIsolatedRun = _codesIsolatedRun;
        if (_indexes != null) this._indexes = _indexes;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_sos", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_class_dotclass_.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_class_dotClass_ }, optional : false }, { name : "_openers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_listdotlist.__type__godot_internaldotcontainerdotlistdotList_listdotList }) }, optional : false }, { name : "_pairPositions", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_t_bracketpairsdott_bracketpairs.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_t_bracketpairsdotT_bracketPairs }, optional : false }, { name : "_codesIsolatedRun", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_class_dotclass_.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_class_dotClass_ }) }, optional : false }, { name : "_indexes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_bracketPairer(_sos, _openers, _pairPositions, _codesIsolatedRun, _indexes);
    }
}
