package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _buildRootHuffmanNode():Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L139"
        if (false) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L140"
            throw new go.AnyInterface(("unexpected size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        _internal.golangdotorg.x.net.http2.hpack.Hpack__lazyroothuffmannode._lazyRootHuffmanNode = _internal.golangdotorg.x.net.http2.hpack.Hpack__newinternalnode._newInternalNode();
        var _leaves = (go.Go.setRef(new go.GoArray<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_node.T_node>(256, 256, ...[for (i in 0 ... (256 > 256 ? 256 : 256 : go.GoInt).toBasic()) ({} : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_node.T_node)]), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_t_nodedott_node.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_t_nodedotT_node }, 256) })) : go.Ref<go.GoArray<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_node.T_node>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L146"
        for (_sym => _code in _internal.golangdotorg.x.net.http2.hpack.Hpack__huffmancodes._huffmanCodes.__copy__()) {
            var _codeLen = (_internal.golangdotorg.x.net.http2.hpack.Hpack__huffmancodelen._huffmanCodeLen[(_sym : go.GoInt)] : go.GoUInt8);
            var _cur = _internal.golangdotorg.x.net.http2.hpack.Hpack__lazyroothuffmannode._lazyRootHuffmanNode;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L150"
            while ((_codeLen > (8 : go.GoUInt8) : Bool)) {
                _codeLen = (_codeLen - ((8 : go.GoUInt8)) : go.GoUInt8);
                var _i = ((_code >> _codeLen : go.GoUInt32) : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L153"
                if (({
                    final value = (@:checkr _cur ?? throw "null pointer dereference")._children[(_i : go.GoInt)];
                    (value == null || (value : Dynamic).__nil__);
                })) {
                    (@:checkr _cur ?? throw "null pointer dereference")._children[(_i : go.GoInt)] = _internal.golangdotorg.x.net.http2.hpack.Hpack__newinternalnode._newInternalNode();
                };
                _cur = (@:checkr _cur ?? throw "null pointer dereference")._children[(_i : go.GoInt)];
            };
            var _shift = ((8 : go.GoUInt8) - _codeLen : go.GoUInt8);
            var __tv0 = (((_code << _shift : go.GoUInt32) : go.GoUInt8) : go.GoInt), __tv1 = (((1 : go.GoInt) << _shift : go.GoInt) : go.GoInt);
var _end = __tv1, _start = __tv0;
            _leaves[(_sym : go.GoInt)]._sym = (_sym : go.GoUInt8);
            _leaves[(_sym : go.GoInt)]._codeLen = _codeLen;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L163"
            {
                var _i = (_start : go.GoInt);
                while ((_i < (_start + _end : go.GoInt) : Bool)) {
                    (@:checkr _cur ?? throw "null pointer dereference")._children[(_i : go.GoInt)] = (go.Go.setRef(_leaves[(_sym : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_t_nodedott_node.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_t_nodedotT_node })) : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_node.T_node>);
                    _i++;
                };
            };
        };
    }
