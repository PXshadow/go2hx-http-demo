package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function repeat(_s:go.GoString, _count:go.GoInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L543"
        {
            final __value__ = _count;
            if (__value__ == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L545"
                return (go.Go.str() : go.GoString)?.__copy__();
            } else if (__value__ == ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L547"
                return _s?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L553"
        if ((_count < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L554"
            throw new go.AnyInterface(("strings: negative Repeat count" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L556"
        if (((_s.length) >= ((2147483647 : go.GoInt) / _count : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L557"
            throw new go.AnyInterface(("strings: Repeat output length overflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _n = ((_s.length) * _count : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L561"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L562"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        {};
        var _chunkMax = (_n : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L577"
        if ((_n > (8192 : go.GoInt) : Bool)) {
            _chunkMax = (((8192 : go.GoInt) / (_s.length) : go.GoInt) * (_s.length) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L579"
            if (_chunkMax == ((0 : go.GoInt))) {
                _chunkMax = (_s.length);
            };
        };
        var _b:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L585"
        _b.grow(_n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L586"
        _b.writeString(_s?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L587"
        while ((_b.len() < _n : Bool)) {
            var _chunk = (_n - _b.len() : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L589"
            if ((_chunk > _b.len() : Bool)) {
                _chunk = _b.len();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L592"
            if ((_chunk > _chunkMax : Bool)) {
                _chunk = _chunkMax;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L595"
            _b.writeString(((_b.string() : go.GoString).__slice__(0, _chunk) : go.GoString)?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L597"
        return (_b.string() : go.GoString)?.__copy__();
    }
