package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
function _getEsc(_chunk:go.GoString):{ var _0 : go.GoInt32; var _1 : go.GoString; var _2 : go.Error; } {
        var _r = (0 : go.GoInt32), _nchunk = ("" : go.GoString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L210"
        if ((((_chunk.length) == ((0 : go.GoInt)) || _chunk[(0 : go.GoInt)] == ((45 : go.GoUInt8)) : Bool) || (_chunk[(0 : go.GoInt)] == (93 : go.GoUInt8)) : Bool)) {
            _err = go._internal.path.Path_errbadpattern.errBadPattern;
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L212"
            return { _0 : _r, _1 : _nchunk, _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L214"
        if (_chunk[(0 : go.GoInt)] == ((92 : go.GoUInt8))) {
            _chunk = (_chunk.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L216"
            if ((_chunk.length) == ((0 : go.GoInt))) {
                _err = go._internal.path.Path_errbadpattern.errBadPattern;
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L218"
                return { _0 : _r, _1 : _nchunk, _2 : _err };
            };
        };
        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString(_chunk?.__copy__()), _r:go.GoInt32 = __tmp__._0, _n:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L222"
        if (((_r == (65533 : go.GoInt32)) && (_n == (1 : go.GoInt)) : Bool)) {
            _err = go._internal.path.Path_errbadpattern.errBadPattern;
        };
        _nchunk = (_chunk.__slice__(_n) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L226"
        if ((_nchunk.length) == ((0 : go.GoInt))) {
            _err = go._internal.path.Path_errbadpattern.errBadPattern;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/match.go#L229"
        return { _0 : _r, _1 : _nchunk, _2 : _err };
    }
