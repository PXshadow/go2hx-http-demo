package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _nextMulti(_i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.Slice<go.GoUInt8> {
        var _j = (0 : go.GoInt);
        var _d = (@:checkr _i ?? throw "null pointer dereference")._multiSeg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L187"
        {
            _j = (1 : go.GoInt);
            while (((_j < (_d.length) : Bool) && !go._internal.unicode.utf8.Utf8_runestart.runeStart(_d[(_j : go.GoInt)]) : Bool)) {
                {};
                _j++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L189"
        while ((_j < (_d.length) : Bool)) {
            var _info = ((@:checkr _i ?? throw "null pointer dereference")._rb._f._info(({ _bytes : _d } : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input), _j)?.__copy__() : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L191"
            if (_info.boundaryBefore()) {
                (@:checkr _i ?? throw "null pointer dereference")._multiSeg = (_d.__slice__(_j) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L193"
                return (_d.__slice__(0, _j) : go.Slice<go.GoUInt8>);
            };
            _j = (_j + ((_info._size : go.GoInt)) : go.GoInt);
        };
        (@:checkr _i ?? throw "null pointer dereference")._next = (@:checkr _i ?? throw "null pointer dereference")._rb._f._nextMain;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L199"
        return (@:checkr _i ?? throw "null pointer dereference")._next(_i);
    }
