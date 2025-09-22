package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function _validateRegistration(_p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>, _s:go.GoString):{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } {
        var _idem = ("" : go.GoString), _bidi = false, _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L439"
        if (!(0 : _internal.golangdotorg.x.text.unicode.norm.Norm_form.Form).isNormalString(_s?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L440"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } = { _0 : _s?.__copy__(), _1 : false, _2 : go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError(_s?.__copy__(), ("V1" : go.GoString)) : _internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_labelerror.T_labelError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_labelerrordott_labelerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_labelerrordotT_labelError })) };
                _idem = __tmp__._0;
                _bidi = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L442"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var __tmp__ = _internal.golangdotorg.x.net.idna.Idna__trie._trie._lookupString((_s.__slice__(_i) : go.GoString)?.__copy__()), _v:go.GoUInt16 = __tmp__._0, _sz:go.GoInt = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L444"
                if (_sz == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L445"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } = { _0 : _s?.__copy__(), _1 : _bidi, _2 : go.Go.asInterface((65533 : _internal.golangdotorg.x.net.idna.Idna_t_runeerror.T_runeError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_runeerrordott_runeerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_runeerrordotT_runeError) };
                        _idem = __tmp__._0;
                        _bidi = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
                _bidi = (_bidi || (_v : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info)._isBidi((_s.__slice__(_i) : go.GoString)?.__copy__()) : Bool);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L449"
                {
                    final __value__ = _p._simplify((_v : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info)._category());
                    if (__value__ == ((8 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category)) || __value__ == ((3 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category))) {} else if (__value__ == ((64 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category)) || __value__ == ((1 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category)) || __value__ == ((0 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category)) || __value__ == ((192 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category))) {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_s.__slice__(_i) : go.GoString)?.__copy__()), _r:go.GoInt32 = __tmp__._0, __0:go.GoInt = __tmp__._1;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L455"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } = { _0 : _s?.__copy__(), _1 : _bidi, _2 : go.Go.asInterface((_r : _internal.golangdotorg.x.net.idna.Idna_t_runeerror.T_runeError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_runeerrordott_runeerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_runeerrordotT_runeError) };
                            _idem = __tmp__._0;
                            _bidi = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                    };
                };
                _i = (_i + (_sz) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L459"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } = { _0 : _s?.__copy__(), _1 : _bidi, _2 : (null : go.Error) };
            _idem = __tmp__._0;
            _bidi = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
