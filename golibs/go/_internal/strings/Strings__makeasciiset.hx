package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _makeASCIISet(_chars:go.GoString):{ var _0 : go._internal.strings.Strings_t_asciiset.T_asciiSet; var _1 : Bool; } {
        var _as = new go._internal.strings.Strings_t_asciiset.T_asciiSet(8, 8, ...[for (i in 0 ... 8) (0 : go.GoUInt32)]), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L879"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_chars.length) : Bool)) {
                var _c = (_chars[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L881"
                if ((_c >= (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L882"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.strings.Strings_t_asciiset.T_asciiSet; var _1 : Bool; } = { _0 : _as.__copy__(), _1 : false };
                        _as = __tmp__._0;
                        _ok = __tmp__._1;
                        __tmp__;
                    };
                };
_as[((_c / (32 : go.GoUInt8) : go.GoUInt8) : go.GoInt)] = (_as[((_c / (32 : go.GoUInt8) : go.GoUInt8) : go.GoInt)] | (((1u32 : go.GoUInt32) << ((_c % (32 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt32)) : go.GoUInt32);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L886"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.strings.Strings_t_asciiset.T_asciiSet; var _1 : Bool; } = { _0 : _as?.__copy__(), _1 : true };
            _as = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
