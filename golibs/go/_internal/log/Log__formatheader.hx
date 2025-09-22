package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
function _formatHeader(_buf:go.Ref<go.Slice<go.GoUInt8>>, _t:go._internal.time.Time_time.Time, _prefix:go.GoString, _flag:go.GoInt, _file:go.GoString, _line:go.GoInt):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L115"
        if ((_flag & (64 : go.GoInt) : go.GoInt) == ((0 : go.GoInt))) {
            @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__(...(_prefix : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L118"
        if ((_flag & (7 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L119"
            if ((_flag & (32 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                _t = _t.uTC()?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L122"
            if ((_flag & (1 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                var __tmp__ = _t.date(), _year:go.GoInt = __tmp__._0, _month:go._internal.time.Time_month.Month = __tmp__._1, _day:go.GoInt = __tmp__._2;
                //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L124"
                go._internal.log.Log__itoa._itoa(_buf, _year, (4 : go.GoInt));
                @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__((47 : go.GoUInt8)) : go.Slice<go.GoUInt8>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L126"
                go._internal.log.Log__itoa._itoa(_buf, (_month : go.GoInt), (2 : go.GoInt));
                @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__((47 : go.GoUInt8)) : go.Slice<go.GoUInt8>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L128"
                go._internal.log.Log__itoa._itoa(_buf, _day, (2 : go.GoInt));
                @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__((32 : go.GoUInt8)) : go.Slice<go.GoUInt8>));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L131"
            if ((_flag & (6 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                var __tmp__ = _t.clock(), _hour:go.GoInt = __tmp__._0, _min:go.GoInt = __tmp__._1, _sec:go.GoInt = __tmp__._2;
                //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L133"
                go._internal.log.Log__itoa._itoa(_buf, _hour, (2 : go.GoInt));
                @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L135"
                go._internal.log.Log__itoa._itoa(_buf, _min, (2 : go.GoInt));
                @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L137"
                go._internal.log.Log__itoa._itoa(_buf, _sec, (2 : go.GoInt));
                //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L138"
                if ((_flag & (4 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                    @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L140"
                    go._internal.log.Log__itoa._itoa(_buf, (_t.nanosecond() / (1000 : go.GoInt) : go.GoInt), (6 : go.GoInt));
                };
                @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__((32 : go.GoUInt8)) : go.Slice<go.GoUInt8>));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L145"
        if ((_flag & (24 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L146"
            if ((_flag & (16 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
                var _short = (_file?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L148"
                {
                    var _i = ((_file.length) - (1 : go.GoInt) : go.GoInt);
                    while ((_i > (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L149"
                        if (_file[(_i : go.GoInt)] == ((47 : go.GoUInt8))) {
                            _short = (_file.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L151"
                            break;
                        };
                        _i--;
                    };
                };
                _file = _short?.__copy__();
            };
            @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__(...(_file : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>));
            @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__((58 : go.GoUInt8)) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L158"
            go._internal.log.Log__itoa._itoa(_buf, _line, (-1 : go.GoInt));
            @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__(...(((": " : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L161"
        if ((_flag & (64 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
            @:_1 (_buf : go.Slice<go.GoUInt8>).__setData__(((_buf : go.Slice<go.GoUInt8>).__append__(...(_prefix : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>));
        };
    }
