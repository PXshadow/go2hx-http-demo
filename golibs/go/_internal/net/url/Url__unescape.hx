package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _unescape(_s:go.GoString, _mode:go._internal.net.url.Url_t_encoding.T_encoding):{ var _0 : go.GoString; var _1 : go.Error; } {
        var _n = (0 : go.GoInt);
        var _hasPlus = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L204"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L205"
                {
                    final __value__ = _s[(_i : go.GoInt)];
                    if (__value__ == ((37 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L207"
                        _n++;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L208"
                        if (((((_i + (2 : go.GoInt) : go.GoInt) >= (_s.length) : Bool) || !go._internal.net.url.Url__ishex._ishex(_s[(_i + (1 : go.GoInt) : go.GoInt)]) : Bool) || !go._internal.net.url.Url__ishex._ishex(_s[(_i + (2 : go.GoInt) : go.GoInt)]) : Bool)) {
                            _s = (_s.__slice__(_i) : go.GoString)?.__copy__();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L210"
                            if (((_s.length) > (3 : go.GoInt) : Bool)) {
                                _s = (_s.__slice__(0, (3 : go.GoInt)) : go.GoString)?.__copy__();
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L213"
                            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go.Go.asInterface((_s : go._internal.net.url.Url_escapeerror.EscapeError), _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_escapeerrordotescapeerror.__type__godot_internaldotnetdoturldotUrl_escapeerrordotEscapeError) };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L221"
                        if (((_mode == ((3 : go._internal.net.url.Url_t_encoding.T_encoding)) && (go._internal.net.url.Url__unhex._unhex(_s[(_i + (1 : go.GoInt) : go.GoInt)]) < (8 : go.GoUInt8) : Bool) : Bool) && ((_s.__slice__(_i, (_i + (3 : go.GoInt) : go.GoInt)) : go.GoString) != ("%25" : go.GoString)) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L222"
                            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go.Go.asInterface(((_s.__slice__(_i, (_i + (3 : go.GoInt) : go.GoInt)) : go.GoString) : go._internal.net.url.Url_escapeerror.EscapeError), _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_escapeerrordotescapeerror.__type__godot_internaldotnetdoturldotUrl_escapeerrordotEscapeError) };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L224"
                        if (_mode == ((4 : go._internal.net.url.Url_t_encoding.T_encoding))) {
                            var _v = ((go._internal.net.url.Url__unhex._unhex(_s[(_i + (1 : go.GoInt) : go.GoInt)]) << (4i64 : go.GoUInt64) : go.GoUInt8) | go._internal.net.url.Url__unhex._unhex(_s[(_i + (2 : go.GoInt) : go.GoInt)]) : go.GoUInt8);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L233"
                            if ((((_s.__slice__(_i, (_i + (3 : go.GoInt) : go.GoInt)) : go.GoString) != (("%25" : go.GoString)) && _v != ((32 : go.GoUInt8)) : Bool) && go._internal.net.url.Url__shouldescape._shouldEscape(_v, (3 : go._internal.net.url.Url_t_encoding.T_encoding)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L234"
                                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go.Go.asInterface(((_s.__slice__(_i, (_i + (3 : go.GoInt) : go.GoInt)) : go.GoString) : go._internal.net.url.Url_escapeerror.EscapeError), _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_escapeerrordotescapeerror.__type__godot_internaldotnetdoturldotUrl_escapeerrordotEscapeError) };
                            };
                        };
                        _i = (_i + ((3 : go.GoInt)) : go.GoInt);
                    } else if (__value__ == ((43 : go.GoUInt8))) {
                        _hasPlus = _mode == ((6 : go._internal.net.url.Url_t_encoding.T_encoding));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L240"
                        _i++;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L242"
                        if ((((((_mode == (3 : go._internal.net.url.Url_t_encoding.T_encoding)) || (_mode == (4 : go._internal.net.url.Url_t_encoding.T_encoding)) : Bool)) && (_s[(_i : go.GoInt)] < (128 : go.GoUInt8) : Bool) : Bool) && go._internal.net.url.Url__shouldescape._shouldEscape(_s[(_i : go.GoInt)], _mode) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L243"
                            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go.Go.asInterface(((_s.__slice__(_i, (_i + (1 : go.GoInt) : go.GoInt)) : go.GoString) : go._internal.net.url.Url_invalidhosterror.InvalidHostError), _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_invalidhosterrordotinvalidhosterror.__type__godot_internaldotnetdoturldotUrl_invalidhosterrordotInvalidHostError) };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L245"
                        _i++;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L249"
        if (((_n == (0 : go.GoInt)) && !_hasPlus : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L250"
            return { _0 : _s?.__copy__(), _1 : (null : go.Error) };
        };
        var _t:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L254"
        _t.grow(((_s.length) - ((2 : go.GoInt) * _n : go.GoInt) : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L255"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L256"
                {
                    final __value__ = _s[(_i : go.GoInt)];
                    if (__value__ == ((37 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L258"
                        _t.writeByte(((go._internal.net.url.Url__unhex._unhex(_s[(_i + (1 : go.GoInt) : go.GoInt)]) << (4i64 : go.GoUInt64) : go.GoUInt8) | go._internal.net.url.Url__unhex._unhex(_s[(_i + (2 : go.GoInt) : go.GoInt)]) : go.GoUInt8));
                        _i = (_i + ((2 : go.GoInt)) : go.GoInt);
                    } else if (__value__ == ((43 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L261"
                        if (_mode == ((6 : go._internal.net.url.Url_t_encoding.T_encoding))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L262"
                            _t.writeByte((32 : go.GoUInt8));
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L264"
                            _t.writeByte((43 : go.GoUInt8));
                        };
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L267"
                        _t.writeByte(_s[(_i : go.GoInt)]);
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L270"
        return { _0 : (_t.string() : go.GoString)?.__copy__(), _1 : (null : go.Error) };
    }
