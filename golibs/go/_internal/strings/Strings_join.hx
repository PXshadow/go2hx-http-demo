package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function join(_elems:go.Slice<go.GoString>, _sep:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L435"
        {
            final __value__ = (_elems.length);
            if (__value__ == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L437"
                return (go.Go.str() : go.GoString)?.__copy__();
            } else if (__value__ == ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L439"
                return _elems[(0 : go.GoInt)]?.__copy__();
            };
        };
        var _n:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L443"
        if (((_sep.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L444"
            if (((_sep.length) >= ((2147483647 : go.GoInt) / (((_elems.length) - (1 : go.GoInt) : go.GoInt)) : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L445"
                throw new go.AnyInterface(("strings: Join output length overflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            _n = (_n + (((_sep.length) * (((_elems.length) - (1 : go.GoInt) : go.GoInt)) : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L449"
        if (_elems != null) for (__0 => _elem in _elems) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L450"
            if (((_elem.length) > ((2147483647 : go.GoInt) - _n : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L451"
                throw new go.AnyInterface(("strings: Join output length overflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            _n = (_n + ((_elem.length)) : go.GoInt);
        };
        var _b:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L457"
        _b.grow(_n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L458"
        _b.writeString(_elems[(0 : go.GoInt)]?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L459"
        if ((_elems.__slice__((1 : go.GoInt)) : go.Slice<go.GoString>) != null) for (__1 => _s in (_elems.__slice__((1 : go.GoInt)) : go.Slice<go.GoString>)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L460"
            _b.writeString(_sep?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L461"
            _b.writeString(_s?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L463"
        return (_b.string() : go.GoString)?.__copy__();
    }
