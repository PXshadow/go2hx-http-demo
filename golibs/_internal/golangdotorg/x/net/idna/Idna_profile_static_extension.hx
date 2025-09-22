package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
@:keep @:allow(_internal.golangdotorg.x.net.idna.Idna.Profile_asInterface) class Profile_static_extension {
    @:keep
    @:tdfield
    static public function _validateLabel( _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>, _s:go.GoString):go.Error {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> = _p;
        var _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L711"
        if (_s == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L712"
            if ((@:checkr _p ?? throw "null pointer dereference")._options._verifyDNSLength) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L713"
                return _err = go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError(_s?.__copy__(), ("A4" : go.GoString)) : _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError }));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L715"
            return _err = (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L717"
        if ((@:checkr _p ?? throw "null pointer dereference")._options._checkHyphens) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L718"
            if (((((_s.length) > (4 : go.GoInt) : Bool) && _s[(2 : go.GoInt)] == ((45 : go.GoUInt8)) : Bool) && (_s[(3 : go.GoInt)] == (45 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L719"
                return _err = go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError(_s?.__copy__(), ("V2" : go.GoString)) : _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError }));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L721"
            if (((_s[(0 : go.GoInt)] == (45 : go.GoUInt8)) || (_s[((_s.length) - (1 : go.GoInt) : go.GoInt)] == (45 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L722"
                return _err = go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError(_s?.__copy__(), ("V3" : go.GoString)) : _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L725"
        if (!(@:checkr _p ?? throw "null pointer dereference")._options._checkJoiners) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L726"
            return _err = (null : go.Error);
        };
        var _trie = (@:checkr _p ?? throw "null pointer dereference")._options._trie;
        var __tmp__ = _trie._lookupString(_s?.__copy__()), _v:go.GoUInt16 = __tmp__._0, _sz:go.GoInt = __tmp__._1;
        var _x = (_v : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L732"
        if (_x._isModifier()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L733"
            return _err = go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError(_s?.__copy__(), ("V5" : go.GoString)) : _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L736"
        if (((go._internal.strings.Strings_index.index(_s?.__copy__(), ("\u200d" : go.GoString)) == (-1 : go.GoInt)) && (go._internal.strings.Strings_index.index(_s?.__copy__(), ("\u200c" : go.GoString)) == (-1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L737"
            return _err = (null : go.Error);
        };
        var _st = (0 : _internal.golangdotorg.x.net.idna.Idna_t_joinstate.T_joinState);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L740"
        {
            var _i = (0 : go.GoInt);
            while (true) {
                var _jt = (_x._joinType() : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L742"
                if ((_s.__slice__(_i, (_i + _sz : go.GoInt)) : go.GoString) == (("\u200d" : go.GoString))) {
                    _jt = (5 : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info);
                } else if ((_s.__slice__(_i, (_i + _sz : go.GoInt)) : go.GoString) == (("\u200c" : go.GoString))) {
                    _jt = (6 : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info);
                };
                _st = _internal.golangdotorg.x.net.idna.Idna__joinstates._joinStates[(_st : go.GoInt)][(_jt : go.GoInt)];
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L748"
                if (_x._isViramaModifier()) {
                    _st = _internal.golangdotorg.x.net.idna.Idna__joinstates._joinStates[(_st : go.GoInt)][(7 : go.GoInt)];
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L751"
                {
                    _i = (_i + (_sz) : go.GoInt);
                    if (_i == ((_s.length))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L752"
                        break;
                    };
                };
                {
                    var __tmp__ = _trie._lookupString((_s.__slice__(_i) : go.GoString)?.__copy__());
                    _v = @:tmpset0 __tmp__._0;
                    _sz = @:tmpset0 __tmp__._1;
                };
                _x = (_v : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L757"
        if (((_st == (5 : _internal.golangdotorg.x.net.idna.Idna_t_joinstate.T_joinState)) || (_st == (4 : _internal.golangdotorg.x.net.idna.Idna_t_joinstate.T_joinState)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L758"
            return _err = go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError(_s?.__copy__(), ("C" : go.GoString)) : _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L760"
        return _err = (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _simplify( _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>, _cat:_internal.golangdotorg.x.net.idna.Idna_t_category.T_category):_internal.golangdotorg.x.net.idna.Idna_t_category.T_category {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L603"
        {
            final __value__ = _cat;
            if (__value__ == ((2 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L605"
                if ((@:checkr _p ?? throw "null pointer dereference")._options._useSTD3Rules) {
                    _cat = (64 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category);
                } else {
                    _cat = (1 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category);
                };
            } else if (__value__ == ((128 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L611"
                if ((@:checkr _p ?? throw "null pointer dereference")._options._useSTD3Rules) {
                    _cat = (64 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category);
                } else {
                    _cat = (8 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category);
                };
            } else if (__value__ == ((3 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L617"
                if (!(@:checkr _p ?? throw "null pointer dereference")._options._transitional) {
                    _cat = (8 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category);
                };
            } else if (__value__ == ((24 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category)) || __value__ == ((40 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category))) {
                _cat = (8 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L624"
        return _cat;
    }
    @:keep
    @:tdfield
    static public function _process( _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>, _s:go.GoString, _toASCII:Bool):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> = _p;
        var _err:go.Error = (null : go.Error);
        var _isBidi:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L340"
        if ((@:checkr _p ?? throw "null pointer dereference")._options._mapping != null) {
            {
                var __tmp__ = (@:checkr _p ?? throw "null pointer dereference")._options._mapping(_p, _s?.__copy__());
                _s = @:tmpset0 __tmp__._0?.__copy__();
                _isBidi = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L344"
        if ((@:checkr _p ?? throw "null pointer dereference")._options._removeLeadingDots) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L345"
            while ((((_s.length) > (0 : go.GoInt) : Bool) && (_s[(0 : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                {};
                _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L351"
        if (((_err == null && (@:checkr _p ?? throw "null pointer dereference")._options._verifyDNSLength : Bool) && (_s == (go.Go.str() : go.GoString)) : Bool)) {
            _err = go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError(_s?.__copy__(), ("A4" : go.GoString)) : _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError }));
        };
        var _labels = ({ _orig : _s?.__copy__() } : _internal.golangdotorg.x.net.idna.Idna_t_labeliter.T_labelIter);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L355"
        while (!_labels._done()) {
            var _label = (_labels._label().__copy__() : go.GoString);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L357"
            if (_label == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L360"
                if (((_err == null) && (@:checkr _p ?? throw "null pointer dereference")._options._verifyDNSLength : Bool)) {
                    _err = go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError(_s.__copy__(), ("A4" : go.GoString)) : _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError }));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L363"
                {
                    _labels._next();
                    continue;
                };
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L365"
            if (go._internal.strings.Strings_hasprefix.hasPrefix(_label.__copy__(), ("xn--" : go.GoString))) {
                var __tmp__ = _internal.golangdotorg.x.net.idna.Idna__decode._decode((_label.__slice__(((("xn--" : go.GoString) : go.GoString).length)) : go.GoString).__copy__()), _u:go.GoString = __tmp__._0, _err2:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L367"
                if (_err2 != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L368"
                    if (_err == null) {
                        _err = _err2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L372"
                    {
                        _labels._next();
                        continue;
                    };
                };
                _isBidi = (_isBidi || (_internal.golangdotorg.x.text.secure.bidirule.Bidirule_directionstring.directionString(_u.__copy__()) != (0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction)) : Bool);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L375"
                _labels._set(_u.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L376"
                if (((_err == null) && ((@:checkr _p ?? throw "null pointer dereference")._options._fromPuny != null) : Bool)) {
                    _err = (@:checkr _p ?? throw "null pointer dereference")._options._fromPuny(_p, _u.__copy__());
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L379"
                if (_err == null) {
                    _err = _p._validateLabel(_u.__copy__());
                };
            } else if (_err == null) {
                _err = _p._validateLabel(_label.__copy__());
            };
            _labels._next();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L389"
        if (((_isBidi && (@:checkr _p ?? throw "null pointer dereference")._options._bidirule != null : Bool) && (_err == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L390"
            {
                _labels._reset();
                while (!_labels._done()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L391"
                    if (!(@:checkr _p ?? throw "null pointer dereference")._options._bidirule(_labels._label().__copy__())) {
                        _err = go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError(_s.__copy__(), ("B" : go.GoString)) : _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError }));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L393"
                        break;
                    };
                    _labels._next();
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L397"
        if (_toASCII) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L398"
            {
                _labels._reset();
                while (!_labels._done()) {
                    var _label = (_labels._label().__copy__() : go.GoString);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L400"
                    if (!_internal.golangdotorg.x.net.idna.Idna__ascii._ascii(_label.__copy__())) {
                        var __tmp__ = _internal.golangdotorg.x.net.idna.Idna__encode._encode(("xn--" : go.GoString), _label.__copy__()), _a:go.GoString = __tmp__._0, _err2:go.Error = __tmp__._1;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L402"
                        if (_err == null) {
                            _err = _err2;
                        };
                        _label = _a.__copy__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L406"
                        _labels._set(_a.__copy__());
                    };
var _n = (_label.length : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L409"
                    if ((((@:checkr _p ?? throw "null pointer dereference")._options._verifyDNSLength && _err == null : Bool) && (((_n == (0 : go.GoInt)) || (_n > (63 : go.GoInt) : Bool) : Bool)) : Bool)) {
                        _err = go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError(_label.__copy__(), ("A4" : go.GoString)) : _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError }));
                    };
                    _labels._next();
                };
            };
        };
        _s = _labels._result()?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L415"
        if (((_toASCII && (@:checkr _p ?? throw "null pointer dereference")._options._verifyDNSLength : Bool) && (_err == null) : Bool)) {
            var _n = (_s.length : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L418"
            if (((_n > (0 : go.GoInt) : Bool) && (_s[(_n - (1 : go.GoInt) : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L419"
                _n--;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L421"
            if ((((_s.length) < (1 : go.GoInt) : Bool) || (_n > (253 : go.GoInt) : Bool) : Bool)) {
                _err = go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError(_s?.__copy__(), ("A4" : go.GoString)) : _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L425"
        return { _0 : _s?.__copy__(), _1 : _err };
    }
    @:keep
    @:tdfield
    static public function string( _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>):go.GoString {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> = _p;
        var _s = ((go.Go.str() : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L247"
        if ((@:checkr _p ?? throw "null pointer dereference")._options._transitional) {
            _s = ("Transitional" : go.GoString);
        } else {
            _s = ("NonTransitional" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L252"
        if ((@:checkr _p ?? throw "null pointer dereference")._options._useSTD3Rules) {
            _s = (_s + ((":UseSTD3Rules" : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L255"
        if ((@:checkr _p ?? throw "null pointer dereference")._options._checkHyphens) {
            _s = (_s + ((":CheckHyphens" : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L258"
        if ((@:checkr _p ?? throw "null pointer dereference")._options._checkJoiners) {
            _s = (_s + ((":CheckJoiners" : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L261"
        if ((@:checkr _p ?? throw "null pointer dereference")._options._verifyDNSLength) {
            _s = (_s + ((":VerifyDNSLength" : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L264"
        return _s?.__copy__();
    }
    @:keep
    @:tdfield
    static public function toUnicode( _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>, _s:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> = _p;
        var _pp = ((_p : _internal.golangdotorg.x.net.idna.Idna_profile.Profile)?.__copy__() : _internal.golangdotorg.x.net.idna.Idna_profile.Profile);
        _pp._options._transitional = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L240"
        return _pp._process(_s?.__copy__(), false);
    }
    @:keep
    @:tdfield
    static public function toASCII( _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>, _s:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L230"
        return _p._process(_s?.__copy__(), true);
    }
}
