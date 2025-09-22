package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.bidi.Bidi.T_bracketPairer_asInterface) class T_bracketPairer_static_extension {
    @:keep
    @:tdfield
    static public function _resolveBrackets( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer>, _dirEmbed:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_, _initialTypes:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>):Void {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L332"
        if ((@:checkr _p ?? throw "null pointer dereference")._pairPositions != null) for (__0 => _loc in (@:checkr _p ?? throw "null pointer dereference")._pairPositions) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L333"
            _p._assignBracketType(_loc?.__copy__(), _dirEmbed, _initialTypes);
        };
    }
    @:keep
    @:tdfield
    static public function _setBracketsToType( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer>, _loc:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpair.T_bracketPair, _dirPair:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_, _initialTypes:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>):Void {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer> = _p;
        (@:checkr _p ?? throw "null pointer dereference")._codesIsolatedRun[(_loc._opener : go.GoInt)] = _dirPair;
        (@:checkr _p ?? throw "null pointer dereference")._codesIsolatedRun[(_loc._closer : go.GoInt)] = _dirPair;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L313"
        {
            var _i = (_loc._opener + (1 : go.GoInt) : go.GoInt);
            while ((_i < _loc._closer : Bool)) {
                var _index = ((@:checkr _p ?? throw "null pointer dereference")._indexes[(_i : go.GoInt)] : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L315"
                if (_initialTypes[(_index : go.GoInt)] != ((12u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L316"
                    break;
                };
(@:checkr _p ?? throw "null pointer dereference")._codesIsolatedRun[(_i : go.GoInt)] = _dirPair;
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L321"
        {
            var _i = (_loc._closer + (1 : go.GoInt) : go.GoInt);
            while ((_i < ((@:checkr _p ?? throw "null pointer dereference")._indexes.length) : Bool)) {
                var _index = ((@:checkr _p ?? throw "null pointer dereference")._indexes[(_i : go.GoInt)] : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L323"
                if (_initialTypes[(_index : go.GoInt)] != ((12u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L324"
                    break;
                };
(@:checkr _p ?? throw "null pointer dereference")._codesIsolatedRun[(_i : go.GoInt)] = _dirPair;
                _i++;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _assignBracketType( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer>, _loc:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpair.T_bracketPair, _dirEmbed:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_, _initialTypes:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_>):Void {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer> = _p;
        var _dirPair = (_p._classifyPairContent(_loc?.__copy__(), _dirEmbed) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L289"
        if (_dirPair == ((10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L290"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L293"
        if (_dirPair != (_dirEmbed)) {
            _dirPair = _p._classBeforePair(_loc?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L296"
            if (((_dirPair == _dirEmbed) || (_dirPair == (10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : Bool)) {
                _dirPair = _dirEmbed;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L306"
        _p._setBracketsToType(_loc?.__copy__(), _dirPair, _initialTypes);
    }
    @:keep
    @:tdfield
    static public function _classBeforePair( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer>, _loc:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpair.T_bracketPair):_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L271"
        {
            var _i = (_loc._opener - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L272"
                {
                    var _dir = (_p._getStrongTypeN0(_i) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                    if (_dir != ((10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L273"
                        return _dir;
                    };
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L277"
        return (@:checkr _p ?? throw "null pointer dereference")._sos;
    }
    @:keep
    @:tdfield
    static public function _classifyPairContent( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer>, _loc:_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpair.T_bracketPair, _dirEmbed:_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_):_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer> = _p;
        var _dirOpposite = (10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L254"
        {
            var _i = (_loc._opener + (1 : go.GoInt) : go.GoInt);
            while ((_i < _loc._closer : Bool)) {
                var _dir = (_p._getStrongTypeN0(_i) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L256"
                if (_dir == ((10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L257"
                    {
                        _i++;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L259"
                if (_dir == (_dirEmbed)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L260"
                    return _dir;
                };
_dirOpposite = _dir;
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L265"
        return _dirOpposite;
    }
    @:keep
    @:tdfield
    static public function _getStrongTypeN0( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer>, _index:go.GoInt):_internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_ {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L234"
        {
            final __value__ = (@:checkr _p ?? throw "null pointer dereference")._codesIsolatedRun[(_index : go.GoInt)];
            if (__value__ == ((2u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((5u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((13u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || __value__ == ((1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L237"
                return (1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
            } else if (__value__ == ((0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L239"
                return (0u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L241"
                return (10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _locateBrackets( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer>, _pairTypes:go.Slice<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType>, _pairValues:go.Slice<go.GoInt32>):Void {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L138"
        if ((@:checkr _p ?? throw "null pointer dereference")._indexes != null) for (_i => _index in (@:checkr _p ?? throw "null pointer dereference")._indexes) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L141"
            if (((_pairTypes[(_index : go.GoInt)] == (0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType)) || ((@:checkr _p ?? throw "null pointer dereference")._codesIsolatedRun[(_i : go.GoInt)] != (10u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L143"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L145"
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    {
                        final __value__ = _pairTypes[(_index : go.GoInt)];
                        if (__value__ == ((1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L148"
                            if ((@:checkr _p ?? throw "null pointer dereference")._openers.len() == ((63 : go.GoInt))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L149"
                                (@:checkr _p ?? throw "null pointer dereference")._openers.init();
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L150"
                                return;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L153"
                            (@:checkr _p ?? throw "null pointer dereference")._openers.pushFront(new go.AnyInterface(_i, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
                            break;
                        } else if (__value__ == ((2 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_brackettype.T_bracketType))) {
                            var _count = (0 : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L158"
                            {
                                var _elem = (@:checkr _p ?? throw "null pointer dereference")._openers.front();
                                while (({
                                    final value = _elem;
                                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                                })) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L159"
                                    _count++;
var _opener = (go.Go.typeAssert((@:checkr _elem ?? throw "null pointer dereference").value, go._internal.internal.reflect.GoType.basic(int_kind)) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L161"
                                    if (_p._matchOpener(_pairValues, _opener, _i)) {
                                        (@:checkr _p ?? throw "null pointer dereference")._pairPositions = ((@:checkr _p ?? throw "null pointer dereference")._pairPositions.__append__((new _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpair.T_bracketPair(_opener, _i) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpair.T_bracketPair)) : _internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairs.T_bracketPairs);
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L165"
                                        while ((_count > (0 : go.GoInt) : Bool)) {
                                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L166"
                                            (@:checkr _p ?? throw "null pointer dereference")._openers.remove((@:checkr _p ?? throw "null pointer dereference")._openers.front());
                                            _count--;
                                        };
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L168"
                                        break;
                                    };
                                    _elem = _elem.next();
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L171"
                            go._internal.sort.Sort_sort.sort(go.Go.asInterface((@:checkr _p ?? throw "null pointer dereference")._pairPositions, _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotbididotbidi_t_bracketpairsdott_bracketpairs.__type___internaldotgolangdotorgdotxdottextdotunicodedotbididotBidi_t_bracketpairsdotT_bracketPairs));
                            break;
                        };
                    };
                    break;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _matchOpener( _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer>, _pairValues:go.Slice<go.GoInt32>, _opener:go.GoInt, _closer:go.GoInt):Bool {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpairer.T_bracketPairer> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/bidi/bracket.go#L125"
        return _pairValues[((@:checkr _p ?? throw "null pointer dereference")._indexes[(_opener : go.GoInt)] : go.GoInt)] == (_pairValues[((@:checkr _p ?? throw "null pointer dereference")._indexes[(_closer : go.GoInt)] : go.GoInt)]);
    }
}
