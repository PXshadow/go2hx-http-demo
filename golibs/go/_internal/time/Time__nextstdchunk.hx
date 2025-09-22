package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _nextStdChunk(_layout:go.GoString):{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } {
        var _prefix = ("" : go.GoString), _std = (0 : go.GoInt), _suffix = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L185"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_layout.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L186"
                {
                    var _c = (_layout[(_i : go.GoInt)] : go.GoInt);
                    {
                        final __value__ = _c;
                        if (__value__ == ((74 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L188"
                            if ((((_layout.length) >= (_i + (3 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (3 : go.GoInt) : go.GoInt)) : go.GoString) == ("Jan" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L189"
                                if ((((_layout.length) >= (_i + (7 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (7 : go.GoInt) : go.GoInt)) : go.GoString) == ("January" : go.GoString)) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L190"
                                    return {
                                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (257 : go.GoInt), _2 : (_layout.__slice__((_i + (7 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                        _prefix = __tmp__._0;
                                        _std = __tmp__._1;
                                        _suffix = __tmp__._2;
                                        __tmp__;
                                    };
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L192"
                                if (!go._internal.time.Time__startswithlowercase._startsWithLowerCase((_layout.__slice__((_i + (3 : go.GoInt) : go.GoInt)) : go.GoString).__copy__())) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L193"
                                    return {
                                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (258 : go.GoInt), _2 : (_layout.__slice__((_i + (3 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                        _prefix = __tmp__._0;
                                        _std = __tmp__._1;
                                        _suffix = __tmp__._2;
                                        __tmp__;
                                    };
                                };
                            };
                        } else if (__value__ == ((77 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L198"
                            if (((_layout.length) >= (_i + (3 : go.GoInt) : go.GoInt) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L199"
                                if ((_layout.__slice__(_i, (_i + (3 : go.GoInt) : go.GoInt)) : go.GoString) == (("Mon" : go.GoString))) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L200"
                                    if ((((_layout.length) >= (_i + (6 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (6 : go.GoInt) : go.GoInt)) : go.GoString) == ("Monday" : go.GoString)) : Bool)) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L201"
                                        return {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (261 : go.GoInt), _2 : (_layout.__slice__((_i + (6 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                            _prefix = __tmp__._0;
                                            _std = __tmp__._1;
                                            _suffix = __tmp__._2;
                                            __tmp__;
                                        };
                                    };
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L203"
                                    if (!go._internal.time.Time__startswithlowercase._startsWithLowerCase((_layout.__slice__((_i + (3 : go.GoInt) : go.GoInt)) : go.GoString).__copy__())) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L204"
                                        return {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (262 : go.GoInt), _2 : (_layout.__slice__((_i + (3 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                            _prefix = __tmp__._0;
                                            _std = __tmp__._1;
                                            _suffix = __tmp__._2;
                                            __tmp__;
                                        };
                                    };
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L207"
                                if ((_layout.__slice__(_i, (_i + (3 : go.GoInt) : go.GoInt)) : go.GoString) == (("MST" : go.GoString))) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L208"
                                    return {
                                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (23 : go.GoInt), _2 : (_layout.__slice__((_i + (3 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                        _prefix = __tmp__._0;
                                        _std = __tmp__._1;
                                        _suffix = __tmp__._2;
                                        __tmp__;
                                    };
                                };
                            };
                        } else if (__value__ == ((48 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L213"
                            if (((((_layout.length) >= (_i + (2 : go.GoInt) : go.GoInt) : Bool) && ((49 : go.GoUInt8) <= _layout[(_i + (1 : go.GoInt) : go.GoInt)] : Bool) : Bool) && (_layout[(_i + (1 : go.GoInt) : go.GoInt)] <= (54 : go.GoUInt8) : Bool) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L214"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : go._internal.time.Time__std0x._std0x[((_layout[(_i + (1 : go.GoInt) : go.GoInt)] - (49 : go.GoUInt8) : go.GoUInt8) : go.GoInt)], _2 : (_layout.__slice__((_i + (2 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L216"
                            if (((((_layout.length) >= (_i + (3 : go.GoInt) : go.GoInt) : Bool) && _layout[(_i + (1 : go.GoInt) : go.GoInt)] == ((48 : go.GoUInt8)) : Bool) && (_layout[(_i + (2 : go.GoInt) : go.GoInt)] == (50 : go.GoUInt8)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L217"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (267 : go.GoInt), _2 : (_layout.__slice__((_i + (3 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                        } else if (__value__ == ((49 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L221"
                            if ((((_layout.length) >= (_i + (2 : go.GoInt) : go.GoInt) : Bool) && (_layout[(_i + (1 : go.GoInt) : go.GoInt)] == (53 : go.GoUInt8)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L222"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (524 : go.GoInt), _2 : (_layout.__slice__((_i + (2 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L224"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (259 : go.GoInt), _2 : (_layout.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                _prefix = __tmp__._0;
                                _std = __tmp__._1;
                                _suffix = __tmp__._2;
                                __tmp__;
                            };
                        } else if (__value__ == ((50 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L227"
                            if ((((_layout.length) >= (_i + (4 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (4 : go.GoInt) : go.GoInt)) : go.GoString) == ("2006" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L228"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (275 : go.GoInt), _2 : (_layout.__slice__((_i + (4 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L230"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (263 : go.GoInt), _2 : (_layout.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                _prefix = __tmp__._0;
                                _std = __tmp__._1;
                                _suffix = __tmp__._2;
                                __tmp__;
                            };
                        } else if (__value__ == ((95 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L233"
                            if ((((_layout.length) >= (_i + (2 : go.GoInt) : go.GoInt) : Bool) && (_layout[(_i + (1 : go.GoInt) : go.GoInt)] == (50 : go.GoUInt8)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L235"
                                if ((((_layout.length) >= (_i + (5 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__((_i + (1 : go.GoInt) : go.GoInt), (_i + (5 : go.GoInt) : go.GoInt)) : go.GoString) == ("2006" : go.GoString)) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L236"
                                    return {
                                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), (_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__(), _1 : (275 : go.GoInt), _2 : (_layout.__slice__((_i + (5 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                        _prefix = __tmp__._0;
                                        _std = __tmp__._1;
                                        _suffix = __tmp__._2;
                                        __tmp__;
                                    };
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L238"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (264 : go.GoInt), _2 : (_layout.__slice__((_i + (2 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L240"
                            if (((((_layout.length) >= (_i + (3 : go.GoInt) : go.GoInt) : Bool) && _layout[(_i + (1 : go.GoInt) : go.GoInt)] == ((95 : go.GoUInt8)) : Bool) && (_layout[(_i + (2 : go.GoInt) : go.GoInt)] == (50 : go.GoUInt8)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L241"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (266 : go.GoInt), _2 : (_layout.__slice__((_i + (3 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                        } else if (__value__ == ((51 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L245"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (525 : go.GoInt), _2 : (_layout.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                _prefix = __tmp__._0;
                                _std = __tmp__._1;
                                _suffix = __tmp__._2;
                                __tmp__;
                            };
                        } else if (__value__ == ((52 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L248"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (527 : go.GoInt), _2 : (_layout.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                _prefix = __tmp__._0;
                                _std = __tmp__._1;
                                _suffix = __tmp__._2;
                                __tmp__;
                            };
                        } else if (__value__ == ((53 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L251"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (529 : go.GoInt), _2 : (_layout.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                _prefix = __tmp__._0;
                                _std = __tmp__._1;
                                _suffix = __tmp__._2;
                                __tmp__;
                            };
                        } else if (__value__ == ((80 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L254"
                            if ((((_layout.length) >= (_i + (2 : go.GoInt) : go.GoInt) : Bool) && (_layout[(_i + (1 : go.GoInt) : go.GoInt)] == (77 : go.GoUInt8)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L255"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (533 : go.GoInt), _2 : (_layout.__slice__((_i + (2 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                        } else if (__value__ == ((112 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L259"
                            if ((((_layout.length) >= (_i + (2 : go.GoInt) : go.GoInt) : Bool) && (_layout[(_i + (1 : go.GoInt) : go.GoInt)] == (109 : go.GoUInt8)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L260"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (534 : go.GoInt), _2 : (_layout.__slice__((_i + (2 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                        } else if (__value__ == ((45 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L264"
                            if ((((_layout.length) >= (_i + (7 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (7 : go.GoInt) : go.GoInt)) : go.GoString) == ("-070000" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L265"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (30 : go.GoInt), _2 : (_layout.__slice__((_i + (7 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L267"
                            if ((((_layout.length) >= (_i + (9 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (9 : go.GoInt) : go.GoInt)) : go.GoString) == ("-07:00:00" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L268"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (33 : go.GoInt), _2 : (_layout.__slice__((_i + (9 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L270"
                            if ((((_layout.length) >= (_i + (5 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (5 : go.GoInt) : go.GoInt)) : go.GoString) == ("-0700" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L271"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (29 : go.GoInt), _2 : (_layout.__slice__((_i + (5 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L273"
                            if ((((_layout.length) >= (_i + (6 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (6 : go.GoInt) : go.GoInt)) : go.GoString) == ("-07:00" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L274"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (32 : go.GoInt), _2 : (_layout.__slice__((_i + (6 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L276"
                            if ((((_layout.length) >= (_i + (3 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (3 : go.GoInt) : go.GoInt)) : go.GoString) == ("-07" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L277"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (31 : go.GoInt), _2 : (_layout.__slice__((_i + (3 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                        } else if (__value__ == ((90 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L281"
                            if ((((_layout.length) >= (_i + (7 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (7 : go.GoInt) : go.GoInt)) : go.GoString) == ("Z070000" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L282"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (25 : go.GoInt), _2 : (_layout.__slice__((_i + (7 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L284"
                            if ((((_layout.length) >= (_i + (9 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (9 : go.GoInt) : go.GoInt)) : go.GoString) == ("Z07:00:00" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L285"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (28 : go.GoInt), _2 : (_layout.__slice__((_i + (9 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L287"
                            if ((((_layout.length) >= (_i + (5 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (5 : go.GoInt) : go.GoInt)) : go.GoString) == ("Z0700" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L288"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (24 : go.GoInt), _2 : (_layout.__slice__((_i + (5 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L290"
                            if ((((_layout.length) >= (_i + (6 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (6 : go.GoInt) : go.GoInt)) : go.GoString) == ("Z07:00" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L291"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (27 : go.GoInt), _2 : (_layout.__slice__((_i + (6 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L293"
                            if ((((_layout.length) >= (_i + (3 : go.GoInt) : go.GoInt) : Bool) && ((_layout.__slice__(_i, (_i + (3 : go.GoInt) : go.GoInt)) : go.GoString) == ("Z07" : go.GoString)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L294"
                                return {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : (26 : go.GoInt), _2 : (_layout.__slice__((_i + (3 : go.GoInt) : go.GoInt)) : go.GoString).__copy__() };
                                    _prefix = __tmp__._0;
                                    _std = __tmp__._1;
                                    _suffix = __tmp__._2;
                                    __tmp__;
                                };
                            };
                        } else if (__value__ == ((46 : go.GoInt)) || __value__ == ((44 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L298"
                            if ((((_i + (1 : go.GoInt) : go.GoInt) < (_layout.length) : Bool) && (((_layout[(_i + (1 : go.GoInt) : go.GoInt)] == (48 : go.GoUInt8)) || (_layout[(_i + (1 : go.GoInt) : go.GoInt)] == (57 : go.GoUInt8)) : Bool)) : Bool)) {
                                var _ch = (_layout[(_i + (1 : go.GoInt) : go.GoInt)] : go.GoUInt8);
                                var _j = (_i + (1 : go.GoInt) : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L301"
                                while (((_j < (_layout.length) : Bool) && (_layout[(_j : go.GoInt)] == _ch) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L302"
                                    _j++;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L305"
                                if (!(go._internal.time.Time__isdigit._isDigit(_layout.__copy__(), _j) : Bool)) {
                                    var _code = (34 : go.GoInt);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L307"
                                    if (_layout[(_i + (1 : go.GoInt) : go.GoInt)] == ((57 : go.GoUInt8))) {
                                        _code = (35 : go.GoInt);
                                    };
                                    var _std = (go._internal.time.Time__stdfracsecond._stdFracSecond(_code, (_j - ((_i + (1 : go.GoInt) : go.GoInt)) : go.GoInt), _c) : go.GoInt);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L311"
                                    return {
                                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : (_layout.__slice__((0 : go.GoInt), _i) : go.GoString).__copy__(), _1 : _std, _2 : (_layout.__slice__(_j) : go.GoString).__copy__() };
                                        _prefix = __tmp__._0;
                                        _std = __tmp__._1;
                                        _suffix = __tmp__._2;
                                        __tmp__;
                                    };
                                };
                            };
                        };
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L316"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoInt; var _2 : go.GoString; } = { _0 : _layout?.__copy__(), _1 : (0 : go.GoInt), _2 : (go.Go.str() : go.GoString)?.__copy__() };
            _prefix = __tmp__._0;
            _std = __tmp__._1;
            _suffix = __tmp__._2;
            __tmp__;
        };
    }
