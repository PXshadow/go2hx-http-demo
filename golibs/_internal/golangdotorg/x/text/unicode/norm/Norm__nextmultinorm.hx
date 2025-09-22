package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _nextMultiNorm(_i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.Slice<go.GoUInt8> {
        var _j = (0 : go.GoInt);
        var _d = (@:checkr _i ?? throw "null pointer dereference")._multiSeg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L207"
        while ((_j < (_d.length) : Bool)) {
            var _info = ((@:checkr _i ?? throw "null pointer dereference")._rb._f._info(({ _bytes : _d } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input), _j)?.__copy__() : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L209"
            if (_info.boundaryBefore()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L210"
                (@:checkr _i ?? throw "null pointer dereference")._rb._compose();
                var _seg = ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0, (@:checkr _i ?? throw "null pointer dereference")._rb._flushCopy(((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>))) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L212"
                (@:checkr _i ?? throw "null pointer dereference")._rb._insertUnsafe(({ _bytes : _d } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input), _j, _info?.__copy__());
                (@:checkr _i ?? throw "null pointer dereference")._multiSeg = (_d.__slice__((_j + (_info._size : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L214"
                return _seg;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L216"
            (@:checkr _i ?? throw "null pointer dereference")._rb._insertUnsafe(({ _bytes : _d } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input), _j, _info?.__copy__());
            _j = (_j + ((_info._size : go.GoInt)) : go.GoInt);
        };
        (@:checkr _i ?? throw "null pointer dereference")._multiSeg = (null : go.Slice<go.GoUInt8>);
        (@:checkr _i ?? throw "null pointer dereference")._next = _internal.golangdotorg.x.text.unicode.norm.Norm__nextcomposed._nextComposed;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L221"
        return _internal.golangdotorg.x.text.unicode.norm.Norm__donormcomposed._doNormComposed(_i);
    }
