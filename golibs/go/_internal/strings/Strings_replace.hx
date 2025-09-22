package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function replace(_s:go.GoString, _old:go.GoString, _new_:go.GoString, _n:go.GoInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1066"
        if (((_old == _new_) || (_n == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1067"
            return _s?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1071"
        {
            var _m = (go._internal.strings.Strings_count.count(_s?.__copy__(), _old?.__copy__()) : go.GoInt);
            if (_m == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1072"
                return _s?.__copy__();
            } else if (((_n < (0 : go.GoInt) : Bool) || (_m < _n : Bool) : Bool)) {
                _n = _m;
            };
        };
        var _b:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1079"
        _b.grow(((_s.length) + (_n * (((_new_.length) - (_old.length) : go.GoInt)) : go.GoInt) : go.GoInt));
        var _start = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1081"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                var _j = (_start : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1083"
                if ((_old.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1084"
                    if ((_i > (0 : go.GoInt) : Bool)) {
                        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_s.__slice__(_start) : go.GoString).__copy__()), __0:go.GoInt32 = __tmp__._0, _wid:go.GoInt = __tmp__._1;
                        _j = (_j + (_wid) : go.GoInt);
                    };
                } else {
                    _j = (_j + (go._internal.strings.Strings_index.index((_s.__slice__(_start) : go.GoString).__copy__(), _old.__copy__())) : go.GoInt);
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1091"
                _b.writeString((_s.__slice__(_start, _j) : go.GoString).__copy__());
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1092"
                _b.writeString(_new_.__copy__());
_start = (_j + (_old.length) : go.GoInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1095"
        _b.writeString((_s.__slice__(_start) : go.GoString)?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1096"
        return (_b.string() : go.GoString)?.__copy__();
    }
