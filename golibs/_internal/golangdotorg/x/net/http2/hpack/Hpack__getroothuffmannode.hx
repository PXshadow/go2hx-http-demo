package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _getRootHuffmanNode():go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_node.T_node> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L134"
        _internal.golangdotorg.x.net.http2.hpack.Hpack__buildrootonce._buildRootOnce.do_(_internal.golangdotorg.x.net.http2.hpack.Hpack__buildroothuffmannode._buildRootHuffmanNode);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L135"
        return _internal.golangdotorg.x.net.http2.hpack.Hpack__lazyroothuffmannode._lazyRootHuffmanNode;
    }
