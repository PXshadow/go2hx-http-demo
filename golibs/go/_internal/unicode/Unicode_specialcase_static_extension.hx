package go._internal.unicode;
@:keep @:allow(go._internal.unicode.Unicode.SpecialCase_asInterface) class SpecialCase_static_extension {
    @:keep
    @:tdfield
    static public function toLower( _special:go._internal.unicode.Unicode_specialcase.SpecialCase, _r:go.GoInt32):go.GoInt32 {
        @:recv var _special:go._internal.unicode.Unicode_specialcase.SpecialCase = _special;
        var __tmp__ = go._internal.unicode.Unicode__to._to((1 : go.GoInt), _r, (_special : go.Slice<go._internal.unicode.Unicode_caserange.CaseRange>)), _r1:go.GoInt32 = __tmp__._0, _hadMapping:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L307"
        if (((_r1 == _r) && !_hadMapping : Bool)) {
            _r1 = go._internal.unicode.Unicode_tolower.toLower(_r);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L310"
        return _r1;
    }
    @:keep
    @:tdfield
    static public function toTitle( _special:go._internal.unicode.Unicode_specialcase.SpecialCase, _r:go.GoInt32):go.GoInt32 {
        @:recv var _special:go._internal.unicode.Unicode_specialcase.SpecialCase = _special;
        var __tmp__ = go._internal.unicode.Unicode__to._to((2 : go.GoInt), _r, (_special : go.Slice<go._internal.unicode.Unicode_caserange.CaseRange>)), _r1:go.GoInt32 = __tmp__._0, _hadMapping:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L298"
        if (((_r1 == _r) && !_hadMapping : Bool)) {
            _r1 = go._internal.unicode.Unicode_totitle.toTitle(_r);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L301"
        return _r1;
    }
    @:keep
    @:tdfield
    static public function toUpper( _special:go._internal.unicode.Unicode_specialcase.SpecialCase, _r:go.GoInt32):go.GoInt32 {
        @:recv var _special:go._internal.unicode.Unicode_specialcase.SpecialCase = _special;
        var __tmp__ = go._internal.unicode.Unicode__to._to((0 : go.GoInt), _r, (_special : go.Slice<go._internal.unicode.Unicode_caserange.CaseRange>)), _r1:go.GoInt32 = __tmp__._0, _hadMapping:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L289"
        if (((_r1 == _r) && !_hadMapping : Bool)) {
            _r1 = go._internal.unicode.Unicode_toupper.toUpper(_r);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L292"
        return _r1;
    }
}
