package go.net.textproto;
/**
    * A Pipeline manages a pipelined in-order request/response sequence.
    * 
    * To use a Pipeline p to manage multiple clients on a connection,
    * each client should run:
    * 
    * 	id := p.Next()	// take a number
    * 
    * 	p.StartRequest(id)	// wait for turn to send request
    * 	«send request»
    * 	p.EndRequest(id)	// notify Pipeline that request is sent
    * 
    * 	p.StartResponse(id)	// wait for turn to read response
    * 	«read response»
    * 	p.EndResponse(id)	// notify Pipeline that response is read
    * 
    * A pipelined server can use the same calls to ensure that
    * responses computed in parallel are written in the correct order.
    
    
    * @see https://pkg.go.dev/net/textproto/#Pipeline
**/
@:eager typedef Pipeline = go._internal.net.textproto.Textproto_pipeline.Pipeline;
/**
    * A Reader implements convenience methods for reading requests
    * or responses from a text protocol network connection.
    
    
    * @see https://pkg.go.dev/net/textproto/#Reader
**/
@:eager typedef Reader = go._internal.net.textproto.Textproto_reader.Reader;
/**
    * An Error represents a numeric error response from a server.
    
    
    * @see https://pkg.go.dev/net/textproto/#Error
**/
@:eager typedef Error = go._internal.net.textproto.Textproto_error.Error;
/**
    * A Conn represents a textual network protocol connection.
    * It consists of a Reader and Writer to manage I/O
    * and a Pipeline to sequence concurrent requests on the connection.
    * These embedded types carry methods with them;
    * see the documentation of those types for details.
    
    
    * @see https://pkg.go.dev/net/textproto/#Conn
**/
@:eager typedef Conn = go._internal.net.textproto.Textproto_conn.Conn;
/**
    * A Writer implements convenience methods for writing
    * requests or responses to a text protocol network connection.
    
    
    * @see https://pkg.go.dev/net/textproto/#Writer
**/
@:eager typedef Writer = go._internal.net.textproto.Textproto_writer.Writer;
/**
    * A MIMEHeader represents a MIME-style header mapping
    * keys to sets of values.
    * @see https://pkg.go.dev/net/textproto/#MIMEHeader
**/
@:eager typedef MIMEHeader = go._internal.net.textproto.Textproto_mimeheader.MIMEHeader;
/**
    * A ProtocolError describes a protocol violation such
    * as an invalid response or a hung-up connection.
    * @see https://pkg.go.dev/net/textproto/#ProtocolError
**/
@:eager typedef ProtocolError = go._internal.net.textproto.Textproto_protocolerror.ProtocolError;
@:eager typedef Pipeline_asInterface = go._internal.net.textproto.Textproto_pipeline_asinterface.Pipeline_asInterface;
@:eager typedef PipelinePointer = go._internal.net.textproto.Textproto_pipelinepointer.PipelinePointer;
@:eager typedef Reader_asInterface = go._internal.net.textproto.Textproto_reader_asinterface.Reader_asInterface;
@:eager typedef ReaderPointer = go._internal.net.textproto.Textproto_readerpointer.ReaderPointer;
@:eager typedef Error_asInterface = go._internal.net.textproto.Textproto_error_asinterface.Error_asInterface;
@:eager typedef ErrorPointer = go._internal.net.textproto.Textproto_errorpointer.ErrorPointer;
@:eager typedef Conn_asInterface = go._internal.net.textproto.Textproto_conn_asinterface.Conn_asInterface;
@:eager typedef ConnPointer = go._internal.net.textproto.Textproto_connpointer.ConnPointer;
@:eager typedef Writer_asInterface = go._internal.net.textproto.Textproto_writer_asinterface.Writer_asInterface;
@:eager typedef WriterPointer = go._internal.net.textproto.Textproto_writerpointer.WriterPointer;
@:eager typedef MIMEHeader_asInterface = go._internal.net.textproto.Textproto_mimeheader_asinterface.MIMEHeader_asInterface;
@:eager typedef MIMEHeaderPointer = go._internal.net.textproto.Textproto_mimeheaderpointer.MIMEHeaderPointer;
@:eager typedef ProtocolError_asInterface = go._internal.net.textproto.Textproto_protocolerror_asinterface.ProtocolError_asInterface;
@:eager typedef ProtocolErrorPointer = go._internal.net.textproto.Textproto_protocolerrorpointer.ProtocolErrorPointer;
@:eager typedef PipelinePointer_asInterface = go._internal.net.textproto.Textproto_pipelinepointer_asinterface.PipelinePointer_asInterface;
@:eager typedef PipelinePointerPointer = go._internal.net.textproto.Textproto_pipelinepointerpointer.PipelinePointerPointer;
@:eager typedef ReaderPointer_asInterface = go._internal.net.textproto.Textproto_readerpointer_asinterface.ReaderPointer_asInterface;
@:eager typedef ReaderPointerPointer = go._internal.net.textproto.Textproto_readerpointerpointer.ReaderPointerPointer;
@:eager typedef ErrorPointer_asInterface = go._internal.net.textproto.Textproto_errorpointer_asinterface.ErrorPointer_asInterface;
@:eager typedef ErrorPointerPointer = go._internal.net.textproto.Textproto_errorpointerpointer.ErrorPointerPointer;
@:eager typedef ConnPointer_asInterface = go._internal.net.textproto.Textproto_connpointer_asinterface.ConnPointer_asInterface;
@:eager typedef ConnPointerPointer = go._internal.net.textproto.Textproto_connpointerpointer.ConnPointerPointer;
@:eager typedef WriterPointer_asInterface = go._internal.net.textproto.Textproto_writerpointer_asinterface.WriterPointer_asInterface;
@:eager typedef WriterPointerPointer = go._internal.net.textproto.Textproto_writerpointerpointer.WriterPointerPointer;
@:eager typedef MIMEHeaderPointer_asInterface = go._internal.net.textproto.Textproto_mimeheaderpointer_asinterface.MIMEHeaderPointer_asInterface;
@:eager typedef MIMEHeaderPointerPointer = go._internal.net.textproto.Textproto_mimeheaderpointerpointer.MIMEHeaderPointerPointer;
@:eager typedef ProtocolErrorPointer_asInterface = go._internal.net.textproto.Textproto_protocolerrorpointer_asinterface.ProtocolErrorPointer_asInterface;
@:eager typedef ProtocolErrorPointerPointer = go._internal.net.textproto.Textproto_protocolerrorpointerpointer.ProtocolErrorPointerPointer;
/**
    * Package textproto implements generic support for text-based request/response
    * protocols in the style of HTTP, NNTP, and SMTP.
    * 
    * The package provides:
    * 
    * Error, which represents a numeric error response from
    * a server.
    * 
    * Pipeline, to manage pipelined requests and responses
    * in a client.
    * 
    * Reader, to read numeric response code lines,
    * key: value headers, lines wrapped with leading spaces
    * on continuation lines, and whole text blocks ending
    * with a dot on a line by itself.
    * 
    * Writer, to write dot-encoded text blocks.
    * 
    * Conn, a convenient packaging of Reader, Writer, and Pipeline for use
    * with a single network connection.
**/
class Textproto {
    /**
        * NewReader returns a new Reader reading from r.
        * 
        * To avoid denial of service attacks, the provided bufio.Reader
        * should be reading from an io.LimitReader or similar Reader to bound
        * the size of responses.
        * @see https://pkg.go.dev/net/textproto/#NewReader
    **/
    static public inline function newReader(_r:go.Ref<go._internal.bufio.Bufio_reader.Reader>):go.Ref<go._internal.net.textproto.Textproto_reader.Reader> return go._internal.net.textproto.Textproto_newreader.newReader(_r);
    /**
        * CanonicalMIMEHeaderKey returns the canonical format of the
        * MIME header key s. The canonicalization converts the first
        * letter and any letter following a hyphen to upper case;
        * the rest are converted to lowercase. For example, the
        * canonical key for "accept-encoding" is "Accept-Encoding".
        * MIME header keys are assumed to be ASCII only.
        * If s contains a space or invalid header field bytes, it is
        * returned without modifications.
        * @see https://pkg.go.dev/net/textproto/#CanonicalMIMEHeaderKey
    **/
    static public inline function canonicalMIMEHeaderKey(_s:go.GoString):go.GoString return go._internal.net.textproto.Textproto_canonicalmimeheaderkey.canonicalMIMEHeaderKey(_s);
    /**
        * NewConn returns a new Conn using conn for I/O.
        * @see https://pkg.go.dev/net/textproto/#NewConn
    **/
    static public inline function newConn(_conn:go._internal.io.Io_readwritecloser.ReadWriteCloser):go.Ref<go._internal.net.textproto.Textproto_conn.Conn> return go._internal.net.textproto.Textproto_newconn.newConn(_conn);
    /**
        * Dial connects to the given address on the given network using net.Dial
        * and then returns a new Conn for the connection.
        * @see https://pkg.go.dev/net/textproto/#Dial
    **/
    static public inline function dial(_network:go.GoString, _addr:go.GoString):{ var _0 : go.Ref<go._internal.net.textproto.Textproto_conn.Conn>; var _1 : go.Error; } return go._internal.net.textproto.Textproto_dial.dial(_network, _addr);
    /**
        * TrimString returns s without leading and trailing ASCII space.
        * @see https://pkg.go.dev/net/textproto/#TrimString
    **/
    static public inline function trimString(_s:go.GoString):go.GoString return go._internal.net.textproto.Textproto_trimstring.trimString(_s);
    /**
        * TrimBytes returns b without leading and trailing ASCII space.
        * @see https://pkg.go.dev/net/textproto/#TrimBytes
    **/
    static public inline function trimBytes(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return go._internal.net.textproto.Textproto_trimbytes.trimBytes(_b);
    /**
        * NewWriter returns a new Writer writing to w.
        * @see https://pkg.go.dev/net/textproto/#NewWriter
    **/
    static public inline function newWriter(_w:go.Ref<go._internal.bufio.Bufio_writer.Writer>):go.Ref<go._internal.net.textproto.Textproto_writer.Writer> return go._internal.net.textproto.Textproto_newwriter.newWriter(_w);
}
