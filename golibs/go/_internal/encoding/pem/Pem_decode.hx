package go._internal.encoding.pem;
import go._internal.bytes.Bytes;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
function decode(_data:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.encoding.pem.Pem_block.Block>; var _1 : go.Slice<go.GoUInt8>; } {
        var _p = (null : go.Ref<go._internal.encoding.pem.Pem_block.Block>), _rest = (null : go.Slice<go.GoUInt8>);
        _rest = _data;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L93"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L94"
            if (go._internal.bytes.Bytes_hasprefix.hasPrefix(_rest, (go._internal.encoding.pem.Pem__pemstart._pemStart.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>))) {
                _rest = (_rest.__slice__(((go._internal.encoding.pem.Pem__pemstart._pemStart.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
            } else {
                var __tmp__ = go._internal.bytes.Bytes_cut.cut(_rest, go._internal.encoding.pem.Pem__pemstart._pemStart), __0:go.Slice<go.GoUInt8> = __tmp__._0, _after:go.Slice<go.GoUInt8> = __tmp__._1, _ok:Bool = __tmp__._2;
                if (_ok) {
                    _rest = _after;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L99"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.encoding.pem.Pem_block.Block>; var _1 : go.Slice<go.GoUInt8>; } = { _0 : null, _1 : _data };
                        _p = __tmp__._0;
                        _rest = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            var _typeLine:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
            {
                var __tmp__ = go._internal.encoding.pem.Pem__getline._getLine(_rest);
                _typeLine = @:tmpset0 __tmp__._0;
                _rest = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L104"
            if (!go._internal.bytes.Bytes_hassuffix.hasSuffix(_typeLine, go._internal.encoding.pem.Pem__pemendofline._pemEndOfLine)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L105"
                continue;
            };
            _typeLine = (_typeLine.__slice__((0 : go.GoInt), ((_typeLine.length) - (go._internal.encoding.pem.Pem__pemendofline._pemEndOfLine.length) : go.GoInt)) : go.Slice<go.GoUInt8>);
            _p = (go.Go.setRef(({ headers : (({
                final x = new go.GoMap.GoStringMap<go.GoString>();
                x.__defaultValue__ = () -> ("" : go.GoString);
                {};
                x;
            } : go.GoMap<go.GoString, go.GoString>) : go.GoMap<go.GoString, go.GoString>), type : (_typeLine : go.GoString)?.__copy__() } : go._internal.encoding.pem.Pem_block.Block), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotpemdotpem_blockdotblock.__type__godot_internaldotencodingdotpemdotPem_blockdotBlock })) : go.Ref<go._internal.encoding.pem.Pem_block.Block>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L114"
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L117"
                if ((_rest.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L118"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.encoding.pem.Pem_block.Block>; var _1 : go.Slice<go.GoUInt8>; } = { _0 : null, _1 : _data };
                        _p = __tmp__._0;
                        _rest = __tmp__._1;
                        __tmp__;
                    };
                };
                var __tmp__ = go._internal.encoding.pem.Pem__getline._getLine(_rest), _line:go.Slice<go.GoUInt8> = __tmp__._0, _next:go.Slice<go.GoUInt8> = __tmp__._1;
                var __tmp__ = go._internal.bytes.Bytes_cut.cut(_line, go._internal.encoding.pem.Pem__colon._colon), _key:go.Slice<go.GoUInt8> = __tmp__._0, _val:go.Slice<go.GoUInt8> = __tmp__._1, _ok:Bool = __tmp__._2;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L123"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L124"
                    break;
                };
                _key = go._internal.bytes.Bytes_trimspace.trimSpace(_key);
                _val = go._internal.bytes.Bytes_trimspace.trimSpace(_val);
                (@:checkr _p ?? throw "null pointer dereference").headers[(_key : go.GoString)] = (_val : go.GoString)?.__copy__();
                _rest = _next;
            };
            var _endIndex:go.GoInt = (0 : go.GoInt), _endTrailerIndex:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L138"
            if ((((@:checkr _p ?? throw "null pointer dereference").headers.length == (0 : go.GoInt)) && go._internal.bytes.Bytes_hasprefix.hasPrefix(_rest, (go._internal.encoding.pem.Pem__pemend._pemEnd.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>)) : Bool)) {
                _endIndex = (0 : go.GoInt);
                _endTrailerIndex = ((go._internal.encoding.pem.Pem__pemend._pemEnd.length) - (1 : go.GoInt) : go.GoInt);
            } else {
                _endIndex = go._internal.bytes.Bytes_index.index(_rest, go._internal.encoding.pem.Pem__pemend._pemEnd);
                _endTrailerIndex = (_endIndex + (go._internal.encoding.pem.Pem__pemend._pemEnd.length) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L146"
            if ((_endIndex < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L147"
                continue;
            };
            var _endTrailer = (_rest.__slice__(_endTrailerIndex) : go.Slice<go.GoUInt8>);
            var _endTrailerLen = ((_typeLine.length) + (go._internal.encoding.pem.Pem__pemendofline._pemEndOfLine.length) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L154"
            if (((_endTrailer.length) < _endTrailerLen : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L155"
                continue;
            };
            var _restOfEndLine = (_endTrailer.__slice__(_endTrailerLen) : go.Slice<go.GoUInt8>);
            _endTrailer = (_endTrailer.__slice__(0, _endTrailerLen) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L160"
            if ((!go._internal.bytes.Bytes_hasprefix.hasPrefix(_endTrailer, _typeLine) || !go._internal.bytes.Bytes_hassuffix.hasSuffix(_endTrailer, go._internal.encoding.pem.Pem__pemendofline._pemEndOfLine) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L162"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L166"
            {
                var __tmp__ = go._internal.encoding.pem.Pem__getline._getLine(_restOfEndLine), _s:go.Slice<go.GoUInt8> = __tmp__._0, __1:go.Slice<go.GoUInt8> = __tmp__._1;
                if ((_s.length) != ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L167"
                    continue;
                };
            };
            var _base64Data = go._internal.encoding.pem.Pem__removespacesandtabs._removeSpacesAndTabs((_rest.__slice__(0, _endIndex) : go.Slice<go.GoUInt8>));
            (@:checkr _p ?? throw "null pointer dereference").bytes = (new go.Slice<go.GoUInt8>((go._internal.encoding.base64.Base64_stdencoding.stdEncoding.decodedLen((_base64Data.length)) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            var __tmp__ = go._internal.encoding.base64.Base64_stdencoding.stdEncoding.decode((@:checkr _p ?? throw "null pointer dereference").bytes, _base64Data), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L173"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L174"
                continue;
            };
            (@:checkr _p ?? throw "null pointer dereference").bytes = ((@:checkr _p ?? throw "null pointer dereference").bytes.__slice__(0, _n) : go.Slice<go.GoUInt8>);
            {
                var __tmp__ = go._internal.encoding.pem.Pem__getline._getLine((_rest.__slice__(((_endIndex + (go._internal.encoding.pem.Pem__pemend._pemEnd.length) : go.GoInt) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>));
                _rest = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/pem/pem.go#L181"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.encoding.pem.Pem_block.Block>; var _1 : go.Slice<go.GoUInt8>; } = { _0 : _p, _1 : _rest };
                _p = __tmp__._0;
                _rest = __tmp__._1;
                __tmp__;
            };
        };
    }
