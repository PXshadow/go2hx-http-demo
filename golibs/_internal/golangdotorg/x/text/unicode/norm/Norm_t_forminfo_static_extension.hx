package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.norm.Norm.T_formInfo_asInterface) class T_formInfo_static_extension {
    @:keep
    @:tdfield
    static public function _quickSpan( _f:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo>, _src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _i:go.GoInt, _end:go.GoInt, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : Bool; } {
        @:recv var _f:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo> = _f;
        var _n = (0 : go.GoInt), _ok = false;
        var _lastCC:go.GoUInt8 = (0 : go.GoUInt8);
        var _ss = ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
        var _lastSegStart = (_i : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L308"
        {
            _n = _end;
            while ((_i < _n : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L309"
                {
                    var _j = (_src._skipASCII(_i, _n) : go.GoInt);
                    if (_i != (_j)) {
                        _i = _j;
                        _lastSegStart = (_i - (1 : go.GoInt) : go.GoInt);
                        _lastCC = (0 : go.GoUInt8);
                        _ss = (0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L314"
                        continue;
                    };
                };
                var _info = ((@:checkr _f ?? throw "null pointer dereference")._info(_src?.__copy__(), _i)?.__copy__() : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L317"
                if (_info._size == ((0 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L318"
                    if (_atEOF) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L320"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _n, _1 : true };
                            _n = __tmp__._0;
                            _ok = __tmp__._1;
                            __tmp__;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L322"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _lastSegStart, _1 : true };
                        _n = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L326"
                {
                    final __value__ = (go.Go.pointer(_ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._next(_info?.__copy__());
                    if (__value__ == ((1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                        _lastSegStart = _i;
                    } else if (__value__ == ((2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L330"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _lastSegStart, _1 : false };
                            _n = __tmp__._0;
                            _ok = __tmp__._1;
                            __tmp__;
                        };
                    } else if (__value__ == ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L332"
                        if ((_lastCC > _info._ccc : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L333"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _lastSegStart, _1 : false };
                                _n = __tmp__._0;
                                _ok = __tmp__._1;
                                __tmp__;
                            };
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L336"
                if ((@:checkr _f ?? throw "null pointer dereference")._composing) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L337"
                    if (!_info._isYesC()) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L338"
                        break;
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L341"
                    if (!_info._isYesD()) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L342"
                        break;
                    };
                };
                _lastCC = _info._ccc;
                _i = (_i + ((_info._size : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L348"
        if (_i == (_n)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L349"
            if (!_atEOF) {
                _n = _lastSegStart;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L352"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _n, _1 : true };
                _n = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L354"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _lastSegStart, _1 : false };
            _n = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
}
