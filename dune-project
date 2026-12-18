(lang dune 3.19)

(name mcp)

(generate_opam_files true)

(source
 (github tmattio/ocaml-mcp))

(authors "Thibaut Mattio <thibaut.mattio@gmail.com>")

(maintainers "Thibaut Mattio <thibaut.mattio@gmail.com>")

(license ISC)

(implicit_transitive_deps false)

(package
 (name mcp)
 (synopsis "Model Context Protocol implementation for OCaml")
 (description
  "An OCaml implementation of the Model Context Protocol (MCP), providing both client and server libraries")
 (depends
  ocaml
  logs
  jsonrpc
  jsonschema
  base64
  (yojson (>= 3.0.0))
  ppx_deriving_yojson
  re
  (alcotest :with-test))
 (tags
  (mcp protocol rpc)))

(package
 (name mcp-eio)
 (synopsis "Eio-based transport layer for MCP")
 (description
  "Provides stdio, socket, and in-memory transports for the Model Context Protocol")
 (depends
  ocaml
  eio
  mcp
  http
  cohttp-eio
  (eio_main :with-test)))
