package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function _validateAndMap(_p:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>, _s:go.GoString):{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } {
        var _vm = ("" : go.GoString), _bidi = false, _err = (null : go.Error);
        var _b:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>), _k:go.GoInt = (0 : go.GoInt);
        var _combinedInfoBits:_internal.golangdotorg.x.net.idna.Idna_t_info.T_info = ((0 : go.GoUInt16) : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L486"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var __tmp__ = _internal.golangdotorg.x.net.idna.Idna__trie._trie._lookupString((_s.__slice__(_i) : go.GoString)?.__copy__()), _v:go.GoUInt16 = __tmp__._0, _sz:go.GoInt = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L488"
                if (_sz == ((0 : go.GoInt))) {
                    _b = (_b.__append__(...((_s.__slice__(_k, _i) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _b = (_b.__append__(...((("�" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    _k = (_s.length);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L492"
                    if (_err == null) {
                        _err = go.Go.asInterface((65533 : _internal.golangdotorg.x.net.idna.Idna_t_runeerror.T_runeError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_runeerrordott_runeerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_runeerrordotT_runeError);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L495"
                    break;
                };
                _combinedInfoBits = (_combinedInfoBits | ((_v : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info)) : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info);
                _bidi = (_bidi || (_v : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info)._isBidi((_s.__slice__(_i) : go.GoString)?.__copy__()) : Bool);
                var _start = (_i : go.GoInt);
                _i = (_i + (_sz) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L502"
                {
                    final __value__ = _p._simplify((_v : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info)._category());
                    if (__value__ == ((8 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L504"
                        continue;
                    } else if (__value__ == ((64 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L506"
                        if (_err == null) {
                            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_s.__slice__(_start) : go.GoString)?.__copy__()), _r:go.GoInt32 = __tmp__._0, __0:go.GoInt = __tmp__._1;
                            _err = go.Go.asInterface((_r : _internal.golangdotorg.x.net.idna.Idna_t_runeerror.T_runeError), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_runeerrordott_runeerror.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_runeerrordotT_runeError);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L510"
                        continue;
                    } else if (__value__ == ((1 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category)) || __value__ == ((3 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category))) {
                        _b = (_b.__append__(...((_s.__slice__(_k, _start) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        _b = (_v : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info)._appendMapping(_b, (_s.__slice__(_start, _i) : go.GoString)?.__copy__());
                    } else if (__value__ == ((192 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category))) {
                        _b = (_b.__append__(...((_s.__slice__(_k, _start) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    } else if (__value__ == ((0 : _internal.golangdotorg.x.net.idna.Idna_t_category.T_category))) {
                        _b = (_b.__append__(...((_s.__slice__(_k, _start) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                        _b = (_b.__append__(...((("�" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                    };
                };
                _k = _i;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L523"
        if (_k == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L525"
            if ((_combinedInfoBits & (8192 : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info) : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info) != ((0 : _internal.golangdotorg.x.net.idna.Idna_t_info.T_info))) {
                _s = ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_form.Form).string(_s?.__copy__()) : go.GoString)?.__copy__();
            };
        } else {
            _b = (_b.__append__(...((_s.__slice__(_k) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L530"
            if ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_form.Form).quickSpan(_b) != ((_b.length))) {
                _b = (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_form.Form).bytes(_b);
            };
            _s = (_b : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L536"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; var _2 : go.Error; } = { _0 : _s?.__copy__(), _1 : _bidi, _2 : _err };
            _vm = __tmp__._0;
            _bidi = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
