package go._internal.unicode.utf8;
function _appendRuneNonASCII(_p:go.Slice<go.GoUInt8>, _r:go.GoInt32):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L385"
        {
            var _i = (_r : go.GoUInt32);
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (_i <= (2047u32 : go.GoUInt32) : Bool))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L387"
                        return (_p.__append__(((192 : go.GoUInt8) | ((_r >> (6i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) : go.GoUInt8), ((128 : go.GoUInt8) | ((_r : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                        break;
                        break;
                    } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && ((_i > (1114111u32 : go.GoUInt32) : Bool) || (((55296u32 : go.GoUInt32) <= _i : Bool) && (_i <= (57343u32 : go.GoUInt32) : Bool) : Bool)))) {
                        _r = (65533 : go.GoInt32);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L390"
                        @:fallthrough {
                            __switchIndex__ = 2;
                            __run__ = true;
                            continue;
                        };
                        break;
                    } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (_i <= (65535u32 : go.GoUInt32) : Bool))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L392"
                        return (_p.__append__(((224 : go.GoUInt8) | ((_r >> (12i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) : go.GoUInt8), ((128 : go.GoUInt8) | (((_r >> (6i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8), ((128 : go.GoUInt8) | ((_r : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                        break;
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L394"
                        return (_p.__append__(((240 : go.GoUInt8) | ((_r >> (18i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) : go.GoUInt8), ((128 : go.GoUInt8) | (((_r >> (12i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8), ((128 : go.GoUInt8) | (((_r >> (6i64 : go.GoUInt64) : go.GoInt32) : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8), ((128 : go.GoUInt8) | ((_r : go.GoUInt8) & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                        break;
                    };
                    break;
                };
                return (null : go.Slice<go.GoUInt8>);
            };
        };
    }
