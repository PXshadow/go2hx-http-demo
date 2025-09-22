package go._internal.unicode.utf8;
function encodeRune(_p:go.Slice<go.GoUInt8>, _r:go.GoInt32):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L344"
        {
            var _i = (_r : go.GoUInt32);
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (_i <= (127u32 : go.GoUInt32) : Bool))) {
                        _p[(0 : go.GoInt)] = (_r : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L347"
                        return (1 : go.GoInt);
                        break;
                        break;
                    } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (_i <= (2047u32 : go.GoUInt32) : Bool))) {
                        _p[(1 : go.GoInt)];
                        _p[(0 : go.GoInt)] = ((192 : go.GoUInt8) | ((_r >> (6i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) : go.GoUInt8);
                        _p[(1 : go.GoInt)] = ((128 : go.GoUInt8) | ((_r : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L352"
                        return (2 : go.GoInt);
                        break;
                        break;
                    } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && ((_i > (1114111u32 : go.GoUInt32) : Bool) || (((55296u32 : go.GoUInt32) <= _i : Bool) && (_i <= (57343u32 : go.GoUInt32) : Bool) : Bool)))) {
                        _r = (65533 : go.GoInt32);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L355"
                        @:fallthrough {
                            __switchIndex__ = 3;
                            __run__ = true;
                            continue;
                        };
                        break;
                    } else if (__switchIndex__ == 3 || (__switchIndex__ == -1 && (_i <= (65535u32 : go.GoUInt32) : Bool))) {
                        _p[(2 : go.GoInt)];
                        _p[(0 : go.GoInt)] = ((224 : go.GoUInt8) | ((_r >> (12i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) : go.GoUInt8);
                        _p[(1 : go.GoInt)] = ((128 : go.GoUInt8) | (((_r >> (6i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8);
                        _p[(2 : go.GoInt)] = ((128 : go.GoUInt8) | ((_r : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L361"
                        return (3 : go.GoInt);
                        break;
                        break;
                    } else {
                        _p[(3 : go.GoInt)];
                        _p[(0 : go.GoInt)] = ((240 : go.GoUInt8) | ((_r >> (18i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) : go.GoUInt8);
                        _p[(1 : go.GoInt)] = ((128 : go.GoUInt8) | (((_r >> (12i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8);
                        _p[(2 : go.GoInt)] = ((128 : go.GoUInt8) | (((_r >> (6i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8);
                        _p[(3 : go.GoInt)] = ((128 : go.GoUInt8) | ((_r : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L368"
                        return (4 : go.GoInt);
                        break;
                    };
                    break;
                };
                return (0 : go.GoInt);
            };
        };
    }
