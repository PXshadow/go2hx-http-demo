package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.Paragraph_asInterface) class Paragraph_static_extension {
    @:keep
    @:tdfield
    static public function line( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph>, _start:go.GoInt, _end:go.GoInt):{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering; var _1 : go.Error; } {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph> = _p;
        var _lineTypes = ((@:checkr _p ?? throw "null pointer dereference")._types.__slice__(_start, _end) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>);
        var __tmp__ = _internal.golangdotorg.x.text.unicode.bidi.Bidi__newparagraph._newParagraph(_lineTypes, ((@:checkr _p ?? throw "null pointer dereference")._pairTypes.__slice__(_start, _end) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType>), ((@:checkr _p ?? throw "null pointer dereference")._pairValues.__slice__(_start, _end) : go.Slice<go.GoInt32>), (-1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level)), _para:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L241"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L242"
            return { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering), _1 : _err };
        };
        var _levels = _para._getLevels((new go.Slice<go.GoInt>(1, 1, ...[(_lineTypes.length)]).__setNumber32__() : go.Slice<go.GoInt>));
        var _o = (_internal.golangdotorg.x.text.unicode.bidi.Bidi__calculateordering._calculateOrdering(_levels, ((@:checkr _p ?? throw "null pointer dereference")._runes.__slice__(_start, _end) : go.Slice<go.GoInt32>))?.__copy__() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L246"
        return { _0 : _o?.__copy__(), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function order( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph>):{ var _0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering; var _1 : go.Error; } {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L214"
        if (((@:checkr _p ?? throw "null pointer dereference")._types.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L215"
            return { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L218"
        if ((@:checkr _p ?? throw "null pointer dereference")._opts != null) for (__0 => _fn in (@:checkr _p ?? throw "null pointer dereference")._opts) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L219"
            _fn((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._options, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_t_optionsdott_options.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_t_optionsdotT_options })) : go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_options.T_options>));
        };
        var _lvl = ((-1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L222"
        if ((@:checkr _p ?? throw "null pointer dereference")._options._defaultDirection == ((1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction))) {
            _lvl = (1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_level.T_level);
        };
        var __tmp__ = _internal.golangdotorg.x.text.unicode.bidi.Bidi__newparagraph._newParagraph((@:checkr _p ?? throw "null pointer dereference")._types, (@:checkr _p ?? throw "null pointer dereference")._pairTypes, (@:checkr _p ?? throw "null pointer dereference")._pairValues, _lvl), _para:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_paragraph.T_paragraph> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L226"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L227"
            return { _0 : (new _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_ordering.Ordering), _1 : _err };
        };
        var _levels = _para._getLevels((new go.Slice<go.GoInt>(1, 1, ...[((@:checkr _p ?? throw "null pointer dereference")._types.length)]).__setNumber32__() : go.Slice<go.GoInt>));
        (@:checkr _p ?? throw "null pointer dereference")._o = _internal.golangdotorg.x.text.unicode.bidi.Bidi__calculateordering._calculateOrdering(_levels, (@:checkr _p ?? throw "null pointer dereference")._runes)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L233"
        return { _0 : (@:checkr _p ?? throw "null pointer dereference")._o?.__copy__(), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function runAt( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph>, _pos:go.GoInt):_internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph> = _p;
        var _c = (0 : go.GoInt);
        var _runNumber = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L172"
        if ((@:checkr _p ?? throw "null pointer dereference")._o._runes != null) for (_i => _r in (@:checkr _p ?? throw "null pointer dereference")._o._runes) {
            _c = (_c + ((_r.length)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L174"
            if ((_pos < _c : Bool)) {
                _runNumber = _i;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L178"
        return (@:checkr _p ?? throw "null pointer dereference")._o.run(_runNumber)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function direction( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph>):_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L161"
        return (@:checkr _p ?? throw "null pointer dereference")._o.direction();
    }
    @:keep
    @:tdfield
    static public function isLeftToRight( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph>):Bool {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L154"
        return _p.direction() == ((0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction));
    }
    @:keep
    @:tdfield
    static public function setString( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph>, _s:go.GoString, _opts:haxe.Rest<_internal.golangdotorg.x.text.unicode.bidi.Bidi_option.Option>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _opts = new go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_option.Option>(_opts.length, 0, ..._opts);
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph> = _p;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        (@:checkr _p ?? throw "null pointer dereference")._p = (_s : go.Slice<go.GoUInt8>);
        (@:checkr _p ?? throw "null pointer dereference")._opts = _opts;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L147"
        return _p._prepareInput();
    }
    @:keep
    @:tdfield
    static public function setBytes( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph>, _b:go.Slice<go.GoUInt8>, _opts:haxe.Rest<_internal.golangdotorg.x.text.unicode.bidi.Bidi_option.Option>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _opts = new go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_option.Option>(_opts.length, 0, ..._opts);
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph> = _p;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        (@:checkr _p ?? throw "null pointer dereference")._p = _b;
        (@:checkr _p ?? throw "null pointer dereference")._opts = _opts;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L136"
        return _p._prepareInput();
    }
    @:keep
    @:tdfield
    static public function _prepareInput( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_paragraph.Paragraph> = _p;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        (@:checkr _p ?? throw "null pointer dereference")._runes = go._internal.bytes.Bytes_runes.runes((@:checkr _p ?? throw "null pointer dereference")._p);
        var _bytecount = (0 : go.GoInt);
        (@:checkr _p ?? throw "null pointer dereference")._pairTypes = (null : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType>);
        (@:checkr _p ?? throw "null pointer dereference")._pairValues = (null : go.Slice<go.GoInt32>);
        (@:checkr _p ?? throw "null pointer dereference")._types = (null : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L104"
        if ((@:checkr _p ?? throw "null pointer dereference")._runes != null) for (__0 => _r in (@:checkr _p ?? throw "null pointer dereference")._runes) {
            var __tmp__ = _internal.golangdotorg.x.text.unicode.bidi.Bidi_lookuprune.lookupRune(_r), _props:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties = __tmp__._0, _i:go.GoInt = __tmp__._1;
            _bytecount = (_bytecount + (_i) : go.GoInt);
            var _cls = (_props.class_() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L108"
            if (_cls == ((7u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L109"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _bytecount, _1 : (null : go.Error) };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            (@:checkr _p ?? throw "null pointer dereference")._types = ((@:checkr _p ?? throw "null pointer dereference")._types.__append__(_cls) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L112"
            if (_props.isOpeningBracket()) {
                (@:checkr _p ?? throw "null pointer dereference")._pairTypes = ((@:checkr _p ?? throw "null pointer dereference")._pairTypes.__append__((1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType)) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType>);
                (@:checkr _p ?? throw "null pointer dereference")._pairValues = ((@:checkr _p ?? throw "null pointer dereference")._pairValues.__append__(_r) : go.Slice<go.GoInt32>);
            } else if (_props.isBracket()) {
                (@:checkr _p ?? throw "null pointer dereference")._pairTypes = ((@:checkr _p ?? throw "null pointer dereference")._pairTypes.__append__((2 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType)) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType>);
                (@:checkr _p ?? throw "null pointer dereference")._pairValues = ((@:checkr _p ?? throw "null pointer dereference")._pairValues.__append__(_r) : go.Slice<go.GoInt32>);
            } else {
                (@:checkr _p ?? throw "null pointer dereference")._pairTypes = ((@:checkr _p ?? throw "null pointer dereference")._pairTypes.__append__((0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType)) : go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType>);
                (@:checkr _p ?? throw "null pointer dereference")._pairValues = ((@:checkr _p ?? throw "null pointer dereference")._pairValues.__append__((0 : go.GoInt32)) : go.Slice<go.GoInt32>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bidi.go#L125"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _bytecount, _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
