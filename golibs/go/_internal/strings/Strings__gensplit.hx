package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _genSplit(_s:go.GoString, _sep:go.GoString, _sepSave:go.GoInt, _n:go.GoInt):go.Slice<go.GoString> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L241"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L242"
            return (null : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L244"
        if (_sep == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L245"
            return go._internal.strings.Strings__explode._explode(_s?.__copy__(), _n);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L247"
        if ((_n < (0 : go.GoInt) : Bool)) {
            _n = (go._internal.strings.Strings_count.count(_s?.__copy__(), _sep?.__copy__()) + (1 : go.GoInt) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L251"
        if ((_n > ((_s.length) + (1 : go.GoInt) : go.GoInt) : Bool)) {
            _n = ((_s.length) + (1 : go.GoInt) : go.GoInt);
        };
        var _a = (new go.Slice<go.GoString>((_n : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L255"
        _n--;
        var _i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L257"
        while ((_i < _n : Bool)) {
            var _m = (go._internal.strings.Strings_index.index(_s?.__copy__(), _sep?.__copy__()) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L259"
            if ((_m < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L260"
                break;
            };
            _a[(_i : go.GoInt)] = (_s.__slice__(0, (_m + _sepSave : go.GoInt)) : go.GoString)?.__copy__();
            _s = (_s.__slice__((_m + (_sep.length) : go.GoInt)) : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L264"
            _i++;
        };
        _a[(_i : go.GoInt)] = _s?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L267"
        return (_a.__slice__(0, (_i + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoString>);
    }
