package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _lastBoundary(_fd:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo>, _b:go.Slice<go.GoUInt8>):go.GoInt {
        var _i = (_b.length : go.GoInt);
        var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__lastrunestart._lastRuneStart(_fd, _b), _info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties = __tmp__._0, _p:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L465"
        if (_p == ((-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L466"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L468"
        if (_info._size == ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L469"
            if (_p == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L470"
                return (-1 : go.GoInt);
            };
            _i = _p;
            {
                var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__lastrunestart._lastRuneStart(_fd, (_b.__slice__(0, _i) : go.Slice<go.GoUInt8>));
                _info = @:tmpset0 __tmp__._0?.__copy__();
                _p = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L474"
            if (_p == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L475"
                return _i;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L478"
        if ((_p + (_info._size : go.GoInt) : go.GoInt) != (_i)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L479"
            return _i;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L481"
        if (_info.boundaryAfter()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L482"
            return _i;
        };
        var _ss = ((0 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafe.T_streamSafe);
        var _v = ((go.Go.pointer(_ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._backwards(_info?.__copy__()) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L486"
        {
            _i = _p;
            while (((_i >= (0 : go.GoInt) : Bool) && (_v != (1 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState)) : Bool)) {
                {
                    var __tmp__ = _internal.golangdotorg.x.text.unicode.norm.Norm__lastrunestart._lastRuneStart(_fd, (_b.__slice__(0, _i) : go.Slice<go.GoUInt8>));
                    _info = @:tmpset0 __tmp__._0.__copy__();
                    _p = @:tmpset0 __tmp__._1;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L488"
                {
                    _v = (go.Go.pointer(_ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._backwards(_info.__copy__());
                    if (_v == ((2 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_ssstate.T_ssState))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L489"
                        break;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L491"
                if ((_p + (_info._size : go.GoInt) : go.GoInt) != (_i)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L492"
                    if (_p == ((-1 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L493"
                        return (-1 : go.GoInt);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L495"
                    return _i;
                };
                _i = _p;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L498"
        return _i;
    }
