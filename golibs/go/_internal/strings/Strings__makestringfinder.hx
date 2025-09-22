package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _makeStringFinder(_pattern:go.GoString):go.Ref<go._internal.strings.Strings_t_stringfinder.T_stringFinder> {
        var _f = (go.Go.setRef(({ _pattern : _pattern?.__copy__(), _goodSuffixSkip : (new go.Slice<go.GoInt>((_pattern.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt>) } : go._internal.strings.Strings_t_stringfinder.T_stringFinder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_stringfinderdott_stringfinder.__type__godot_internaldotstringsdotStrings_t_stringfinderdotT_stringFinder })) : go.Ref<go._internal.strings.Strings_t_stringfinder.T_stringFinder>);
        var _last = ((_pattern.length) - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L58"
        for (_i => _ in (@:checkr _f ?? throw "null pointer dereference")._badCharSkip.__copy__()) {
            (@:checkr _f ?? throw "null pointer dereference")._badCharSkip[(_i : go.GoInt)] = (_pattern.length);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L64"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _last : Bool)) {
                (@:checkr _f ?? throw "null pointer dereference")._badCharSkip[(_pattern[(_i : go.GoInt)] : go.GoInt)] = (_last - _i : go.GoInt);
                _i++;
            };
        };
        var _lastPrefix = (_last : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L72"
        {
            var _i = (_last : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L73"
                if (go._internal.strings.Strings_hasprefix.hasPrefix(_pattern.__copy__(), (_pattern.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__())) {
                    _lastPrefix = (_i + (1 : go.GoInt) : go.GoInt);
                };
(@:checkr _f ?? throw "null pointer dereference")._goodSuffixSkip[(_i : go.GoInt)] = ((_lastPrefix + _last : go.GoInt) - _i : go.GoInt);
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L80"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _last : Bool)) {
                var _lenSuffix = (go._internal.strings.Strings__longestcommonsuffix._longestCommonSuffix(_pattern.__copy__(), (_pattern.__slice__((1 : go.GoInt), (_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__()) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L82"
                if (_pattern[(_i - _lenSuffix : go.GoInt)] != (_pattern[((_last - _lenSuffix : go.GoInt) : go.GoInt)])) {
                    (@:checkr _f ?? throw "null pointer dereference")._goodSuffixSkip[(_last - _lenSuffix : go.GoInt)] = ((_lenSuffix + _last : go.GoInt) - _i : go.GoInt);
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/search.go#L88"
        return _f;
    }
