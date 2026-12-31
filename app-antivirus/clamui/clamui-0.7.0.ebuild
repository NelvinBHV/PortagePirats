EAPI=8
RUST_MIN_VER="1.95.0"
CRATES="
	addr2line@0.26.1
	adler2@2.0.1
	aes@0.9.4
	aho-corasick@1.1.5
	alloc-no-stdlib@3.0.0
	alloc-stdlib@0.3.0
	allocator-api2@0.2.22
	android_system_properties@0.1.7
	annotate-snippets@0.12.18
	anstyle@1.0.15
	anyhow@1.0.105
	arbitrary@1.5.0
	arboard@3.7.0
	arc-swap@1.9.5
	ascii_tree@0.1.1
	asn1-rs-derive@0.6.0
	asn1-rs-impl@0.2.0
	asn1-rs@0.7.2
	async-broadcast@0.7.2
	async-channel@2.5.0
	async-executor@1.14.1
	async-io@2.6.0
	async-lock@3.5.0
	async-process@2.6.0
	async-recursion@1.2.0
	async-signal@0.2.15
	async-task@4.8.0
	async-trait@0.1.92
	atk-sys@0.19.0
	atk@0.19.0
	atomic-waker@1.1.2
	autocfg@1.5.2
	base16ct@1.0.0
	base64@0.21.7
	base64@0.22.1
	base64@0.23.1
	base64ct@1.8.3
	bit-set@0.11.1
	bit-vec@0.10.2
	bitflags@2.13.2
	bitvec@1.1.1
	block-buffer@0.10.4
	block-buffer@0.12.2
	block-padding@0.4.2
	block2@0.6.2
	blocking@1.7.0
	brotli-decompressor@6.4.2
	brotli@9.1.6
	bstr@1.14.0
	bumpalo@3.20.4
	bytemuck@1.25.2
	byteorder-lite@0.1.0
	byteorder@1.5.1
	bytes@1.12.2
	cairo-rs@0.22.11
	cairo-sys-rs@0.22.9
	camino@1.2.6
	cargo-platform@0.3.3
	cargo_metadata@0.23.1
	cargo_toml@1.0.1
	cbc@0.2.1
	cc@1.14.0
	cesu8@1.1.0
	cfb@0.14.0
	cfg-expr@0.20.11
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	chacha20@0.10.2
	cipher@0.5.2
	clipboard-win@5.5.0
	cmov@0.5.4
	cobs@0.3.0
	combine@4.6.10
	concurrent-queue@2.5.0
	const-oid@0.10.3
	constant_time_eq@0.6.2
	cookie@0.18.4
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	core-graphics-types@0.2.0
	core-graphics@0.25.0
	countme@3.0.1
	cpp_demangle@0.5.1
	cpubits@0.1.1
	cpufeatures@0.2.17
	cpufeatures@0.3.2
	cranelift-assembler-x64-meta@0.135.12
	cranelift-assembler-x64@0.135.12
	cranelift-bforest@0.135.12
	cranelift-bitset@0.135.12
	cranelift-codegen-meta@0.135.12
	cranelift-codegen-shared@0.135.12
	cranelift-codegen@0.135.12
	cranelift-control@0.135.12
	cranelift-entity@0.135.12
	cranelift-frontend@0.135.12
	cranelift-isle@0.135.12
	cranelift-native@0.135.12
	cranelift-srcgen@0.135.12
	crc32fast@1.5.6
	crossbeam-channel@0.5.17
	crossbeam-deque@0.8.8
	crossbeam-epoch@0.9.21
	crossbeam-queue@0.3.14
	crossbeam-utils@0.8.23
	crunchy@0.2.4
	crypto-bigint@0.7.12
	crypto-common@0.1.7
	crypto-common@0.2.2
	crypto-primes@0.7.2
	cssparser-macros@0.7.1
	cssparser@0.38.0
	ctor@1.0.15
	ctutils@0.4.9
	daachorse@5.1.0
	darling@0.24.1
	darling_core@0.24.1
	darling_macro@0.24.1
	data-encoding@2.11.1
	dbus@0.9.12
	der-parser@10.0.0
	der@0.8.3
	deranged@0.5.9
	derive_more-impl@2.1.1
	derive_more@2.1.1
	digest@0.10.7
	digest@0.11.3
	dirs-sys@0.5.0
	dirs@7.0.0
	dispatch2@0.3.1
	displaydoc@0.2.7
	dlib@0.5.3
	dlopen2@0.8.2
	dlopen2_derive@0.4.3
	dom_query@0.30.0
	downcast-rs@1.2.1
	dpi@0.1.2
	dsa@0.7.0
	dtoa-short@0.3.5
	dtoa@1.0.11
	dunce@1.0.5
	dyn-clone@1.0.20
	ecdsa@0.17.1
	either@1.19.0
	elliptic-curve@0.14.3
	embed-resource@3.0.12
	embed_plist@1.2.2
	embedded-io@0.4.0
	embedded-io@0.6.1
	endi@1.1.1
	enumflags2@0.7.12
	enumflags2_derive@0.7.12
	equivalent@1.0.3
	erased-serde@0.4.12
	errno@0.3.15
	error-code@3.4.0
	event-listener-strategy@0.5.4
	event-listener@5.4.2
	fallible-iterator@0.3.0
	fallible-streaming-iterator@0.1.9
	fastrand@2.5.0
	fax@0.2.7
	fdeflate@0.3.7
	ff@0.14.0
	fiat-crypto@0.3.0
	field-offset@0.3.6
	find-msvc-tools@0.1.18
	fixedbitset@0.5.9
	flate2@1.1.11
	fnv@1.0.7
	foldhash@0.1.5
	foldhash@0.2.0
	foreign-types-macros@0.2.4
	foreign-types-shared@0.3.1
	foreign-types@0.5.0
	form_urlencoded@1.2.3
	fs2@0.4.3
	funty@2.0.0
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-executor@0.3.34
	futures-io@0.3.34
	futures-lite@2.7.0
	futures-macro@0.3.34
	futures-sink@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	futures@0.3.34
	gdk-pixbuf-sys@0.22.9
	gdk-pixbuf@0.22.11
	gdk-sys@0.19.0
	gdk@0.19.0
	gdkwayland-sys@0.19.0
	gdkx11-sys@0.19.0
	gdkx11@0.19.0
	generic-array@0.14.7
	gethostname@1.1.0
	getrandom@0.2.17
	getrandom@0.3.4
	getrandom@0.4.4
	gimli@0.33.0
	gimli@0.34.1
	gio-sys@0.22.11
	gio@0.22.11
	glib-macros@0.22.11
	glib-sys@0.22.11
	glib@0.22.11
	glob@0.3.4
	globset@0.4.22
	globwalk@0.9.1
	gobject-sys@0.22.9
	group@0.14.0
	gtk-sys@0.19.0
	gtk3-macros@0.19.0
	gtk@0.19.0
	half@2.7.1
	hashbrown@0.12.3
	hashbrown@0.14.5
	hashbrown@0.15.5
	hashbrown@0.16.1
	hashbrown@0.17.2
	hashlink@0.12.3
	heck@0.5.0
	hermit-abi@0.5.3
	hex@0.4.3
	hkdf@0.13.0
	hmac@0.13.0
	html5ever@0.40.1
	http-body-util@0.1.5
	http-body@1.1.0
	http@1.6.0
	httparse@1.10.1
	hybrid-array@0.4.16
	hyper-rustls@0.27.11
	hyper-util@0.1.22
	hyper@1.13.1
	iana-time-zone-haiku@0.1.2
	iana-time-zone@0.1.65
	ico@0.6.0
	icu_casemap@2.4.0
	icu_casemap_data@2.4.0
	icu_collections@2.4.0
	icu_locale_core@2.4.0
	icu_normalizer@2.4.0
	icu_normalizer_data@2.4.0
	icu_properties@2.4.0
	icu_properties_data@2.4.0
	icu_provider@2.4.0
	id-arena@2.3.0
	ident_case@1.0.1
	idna@1.1.0
	idna_adapter@1.2.2
	ignore@0.4.35
	image@0.25.10
	indexmap@1.9.3
	indexmap@2.15.0
	infer@0.22.0
	inout@0.2.6
	intaglio@1.15.1
	inventory@0.3.27
	ipnet@2.12.3
	is-docker@0.2.0
	is-wsl@0.4.0
	itertools@0.14.0
	itertools@0.15.0
	itoa@1.0.19
	javascriptcore-rs-sys@2.1.0
	javascriptcore-rs@2.1.0
	jiff-core@1.1.1
	jiff-static@1.1.1
	jiff@1.1.1
	jni-sys-macros@0.4.1
	jni-sys@0.3.1
	jni-sys@0.4.1
	jni@0.21.1
	js-sys@0.3.107
	json-patch@5.0.0
	jsonptr@0.8.2
	keyboard-types@0.8.3
	ksni@0.3.9
	lazy_static@1.5.1
	leb128fmt@0.1.0
	libappindicator-sys@0.10.0
	libappindicator@0.10.0
	libc@0.2.192
	libdbus-sys@0.2.7
	libloading@0.8.9
	libloading@0.9.1
	libm@0.2.16
	libredox@0.1.25
	libsqlite3-sys@0.41.0
	link-section@0.19.5
	linux-raw-sys@0.12.1
	litemap@0.8.3
	lock_api@0.4.14
	log@0.4.35
	logos-codegen@0.16.2
	logos-derive@0.16.2
	logos@0.16.2
	lru-slab@0.1.3
	mac-notification-sys@0.6.16
	mach2@0.6.0
	markup5ever@0.40.0
	md-5@0.11.0
	md2@0.11.0
	memchr@2.8.4
	memfd@0.6.6
	memmap2@0.9.12
	memoffset@0.9.1
	mime@0.3.18
	mime_guess@2.0.5
	minimal-lexical@0.2.1
	miniz_oxide@0.8.9
	miniz_oxide@0.9.1
	mio@1.2.6
	moxcms@0.8.2
	muda@0.22.3
	ndk-context@0.1.1
	ndk-sys@0.6.0+11769913
	ndk@0.9.0
	new_debug_unreachable@1.0.6
	nix@0.32.0
	nom@7.1.3
	nom@8.0.0
	notify-rust@4.18.0
	num-bigint@0.4.8
	num-complex@0.4.6
	num-conv@0.2.2
	num-derive@0.5.1
	num-integer@0.1.47
	num-iter@0.1.46
	num-rational@0.4.2
	num-traits@0.2.19
	num@0.4.3
	num_enum@0.7.6
	num_enum_derive@0.7.6
	objc2-app-kit@0.3.2
	objc2-cloud-kit@0.3.2
	objc2-core-data@0.3.2
	objc2-core-foundation@0.3.2
	objc2-core-graphics@0.3.2
	objc2-core-image@0.3.2
	objc2-core-location@0.3.2
	objc2-core-text@0.3.2
	objc2-encode@4.1.0
	objc2-exception-helper@0.1.1
	objc2-foundation@0.3.2
	objc2-io-surface@0.3.2
	objc2-quartz-core@0.3.2
	objc2-ui-kit@0.3.2
	objc2-uniform-type-identifiers@0.3.2
	objc2-user-notifications@0.3.2
	objc2-web-kit@0.3.2
	objc2@0.6.5
	object@0.39.1
	oid-registry@0.8.1
	once_cell@1.21.4
	open@5.4.5
	option-ext@0.2.0
	ordered-stream@0.2.0
	os_pipe@1.2.4
	p256@0.14.0
	p384@0.14.0
	pango-sys@0.22.11
	pango@0.22.9
	parking@2.2.1
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	pastey@0.2.3
	pem-rfc7468@1.0.0
	percent-encoding@2.3.2
	petgraph@0.8.3
	phf@0.14.0
	phf_codegen@0.14.0
	phf_generator@0.14.0
	phf_macros@0.14.0
	phf_shared@0.14.0
	pin-project-lite@0.2.19
	piper@0.2.5
	pkcs1@0.8.0
	pkcs8@0.11.0
	pkg-config@0.3.34
	plist@1.10.5
	png@0.18.1
	polling@3.12.0
	pollster@1.0.3
	portable-atomic-util@0.2.8
	portable-atomic@1.15.0
	postcard@1.2.0
	potential_utf@0.1.6
	powerfmt@0.2.1
	precomputed-hash@0.1.1
	primefield@0.14.0
	primeorder@0.14.0
	proc-macro-crate@3.5.0
	proc-macro2@1.0.107
	protobuf-support@3.7.2
	protobuf@3.7.2
	pulley-interpreter@48.0.12
	pulley-macros@48.0.12
	pxfm@0.2.2
	quick-error@2.0.1
	quick-xml@0.41.0
	quick-xml@0.42.0
	quinn-proto@0.11.19
	quinn-udp@0.5.16
	quinn@0.11.12
	quote@1.0.47
	r-efi@5.3.0
	r-efi@7.2.0
	radium@0.7.0
	rand@0.10.5
	rand_core@0.10.1
	rand_pcg@0.10.3
	raw-window-handle@0.6.2
	redox_syscall@0.5.18
	redox_users@0.5.3
	regalloc2@0.15.4
	regex-automata@0.4.19
	regex-syntax@0.8.12
	regex@1.13.2
	reqwest@0.12.28
	reqwest@0.13.5
	rfc6979@0.6.0
	rfd@0.18.0
	ring@0.17.14
	rowan@0.17.0
	rsa@0.10.0
	rsqlite-vfs@0.2.0
	rusqlite@0.44.0
	rustc-demangle@0.1.28
	rustc-hash@1.1.0
	rustc-hash@2.1.5
	rustc_version@0.4.1
	rusticata-macros@4.1.0
	rustix@1.1.6
	rustls-pki-types@1.16.0
	rustls-webpki@0.103.17
	rustls@0.23.49
	rustversion@1.0.23
	ryu@1.0.23
	same-file@1.0.6
	schemars@0.8.22
	schemars_derive@0.8.22
	scoped-tls@1.0.1
	scopeguard@1.2.0
	sec1@0.8.1
	secret-service@5.2.0
	selectors@0.41.0
	semver@1.0.28
	serde-untagged@0.1.9
	serde@1.0.230
	serde_core@1.0.230
	serde_derive@1.0.230
	serde_derive_internals@0.29.1
	serde_json@1.0.157
	serde_repr@0.1.21
	serde_spanned@1.1.3
	serde_urlencoded@0.7.1
	serde_with@3.25.0
	serde_with_macros@3.25.0
	serdect@0.4.3
	serialize-to-javascript-impl@0.1.2
	serialize-to-javascript@0.1.2
	servo_arc@0.5.0
	sha1@0.11.0
	sha2@0.10.9
	sha2@0.11.3
	shlex@2.0.1
	signal-hook-registry@1.4.9
	signal-hook@0.4.6
	signature@3.0.0
	simd-adler32@0.3.10
	siphasher@1.0.5
	slab@0.4.12
	smallvec@1.16.6
	socket2@0.6.7
	soup3-sys@0.9.0
	soup3@0.9.0
	spki@0.8.1
	sqlite-wasm-rs@0.7.1
	stable_deref_trait@1.2.1
	static_vcruntime@3.0.0
	string_cache@0.11.0
	string_cache_codegen@0.11.2
	strsim@0.11.1
	strum_macros@0.28.0
	subtle@2.6.1
	swift-rs@1.0.9
	syn@2.0.119
	syn@3.0.10
	sync_wrapper@1.0.3
	synstructure@0.13.2
	synstructure@0.14.0
	system-deps@7.0.8
	system-deps@9.0.1
	tao-macros@0.1.4
	tao@0.38.0
	tap@1.0.1
	target-lexicon@0.13.5
	tauri-build@2.8.1
	tauri-codegen@2.8.1
	tauri-macros@2.8.1
	tauri-plugin-clipboard-manager@2.5.0
	tauri-plugin-notification@2.8.1
	tauri-plugin-single-instance@2.5.5
	tauri-plugin@2.8.1
	tauri-runtime-wry@2.14.0
	tauri-runtime@2.13.1
	tauri-utils@2.11.1
	tauri-winres@0.3.7
	tauri-winrt-notification@0.7.3
	tauri@2.13.1
	tempfile@3.27.0
	tendril@0.5.1
	termcolor@1.4.1
	text-size@1.1.1
	thiserror-impl@1.0.69
	thiserror-impl@2.0.21
	thiserror@1.0.69
	thiserror@2.0.21
	tiff@0.11.3
	time-core@0.1.9
	time-macros@0.2.32
	time@0.3.55
	tinystr@0.8.5
	tinyvec@1.13.3
	tokio-macros@2.7.2
	tokio-rustls@0.26.6
	tokio-util@0.7.20
	tokio@1.54.2
	toml@1.2.3+spec-1.1.0
	toml_datetime@1.1.3+spec-1.1.0
	toml_edit@0.25.22+spec-1.1.0
	toml_parser@1.1.7+spec-1.1.0
	toml_writer@1.2.0+spec-1.1.0
	tower-http@0.6.11
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-attributes@0.1.32
	tracing-core@0.1.37
	tracing@0.1.45
	tray-icon@0.27.0
	tree_magic_mini@3.2.2
	try-lock@0.2.5
	typed-path@0.13.0
	typeid@1.0.3
	typenum@1.20.1
	uds_windows@1.2.1
	unicase@2.10.0
	unicode-ident@1.0.27
	unicode-segmentation@1.14.0
	unicode-width@0.2.3
	untrusted@0.9.0
	url@2.5.9
	urlpattern@0.6.0
	utf8_iter@1.1.0
	utf_types@1.0.0
	uuid@1.29.3
	vcpkg@0.2.15
	version-compare@0.2.2
	version_check@0.9.5
	vswhom-sys@0.1.3
	vswhom@0.1.0
	walkdir@2.5.1
	walrus-macro@0.26.1
	walrus@0.29.1
	want@0.3.2
	wasi@0.11.1+wasi-snapshot-preview1
	wasip2@1.0.4+wasi-0.2.12
	wasm-bindgen-futures@0.4.80
	wasm-bindgen-macro-support@0.2.130
	wasm-bindgen-macro@0.2.130
	wasm-bindgen-shared@0.2.130
	wasm-bindgen@0.2.130
	wasm-encoder@0.245.1
	wasm-encoder@0.254.2
	wasm-streams@0.5.0
	wasmparser@0.245.1
	wasmparser@0.254.2
	wasmprinter@0.254.2
	wasmtime-environ@48.0.12
	wasmtime-internal-component-util@48.0.12
	wasmtime-internal-core@48.0.12
	wasmtime-internal-cranelift@48.0.12
	wasmtime-internal-fiber@48.0.12
	wasmtime-internal-jit-debug@48.0.12
	wasmtime-internal-jit-icache-coherence@48.0.12
	wasmtime-internal-unwinder@48.0.12
	wasmtime-internal-versioned-export-macros@48.0.12
	wasmtime@48.0.12
	wayland-backend@0.3.17
	wayland-client@0.31.15
	wayland-protocols-wlr@0.3.12
	wayland-protocols@0.32.13
	wayland-scanner@0.31.11
	wayland-sys@0.31.11
	web-sys@0.3.107
	web-time@1.1.0
	web_atoms@0.3.0
	webkit2gtk-sys@3.1.0
	webkit2gtk@3.1.0
	webpki-roots@1.0.12
	webview2-com-macros@0.8.1
	webview2-com-sys@0.39.1
	webview2-com@0.39.1
	weezl@0.1.12
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-util@0.1.11
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	window-vibrancy@0.8.1
	windows-collections@0.2.0
	windows-collections@0.3.2
	windows-core@0.61.2
	windows-core@0.62.2
	windows-future@0.2.1
	windows-future@0.3.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.1.3
	windows-link@0.101.0
	windows-link@0.2.1
	windows-numerics@0.2.0
	windows-numerics@0.3.1
	windows-result@0.3.4
	windows-result@0.4.1
	windows-strings@0.4.2
	windows-strings@0.5.1
	windows-sys@0.101.0
	windows-sys@0.45.0
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.42.2
	windows-targets@0.52.6
	windows-threading@0.1.0
	windows-threading@0.2.1
	windows-version@0.1.7
	windows@0.61.3
	windows@0.62.2
	windows_aarch64_gnullvm@0.42.2
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.42.2
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.42.2
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.42.2
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.42.2
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.42.2
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.42.2
	windows_x86_64_msvc@0.52.6
	winnow@1.0.5
	winreg@0.56.0
	wit-bindgen@0.57.1
	wl-clipboard-rs@0.9.5
	wnaf@0.14.1
	writeable@0.6.4
	wry@0.58.2
	wyz@0.5.1
	x11-dl@2.21.0
	x11@2.21.0
	x11rb-protocol@0.13.2
	x11rb@0.13.2
	x509-parser@0.18.1
	yara-x-macros@1.25.0
	yara-x-parser@1.25.0
	yara-x@1.25.0
	yoke-derive@0.8.4
	yoke@0.8.4
	zbus@5.19.2
	zbus_macros@5.19.2
	zbus_names@4.3.5
	zcheapstr@1.4.0
	zerocopy-derive@0.8.66
	zerocopy@0.8.66
	zerofrom-derive@0.1.8
	zerofrom@0.1.8
	zeroize@1.9.2
	zeroize_derive@1.5.0
	zerotrie@0.2.5
	zerovec-derive@0.11.7
	zerovec@0.11.9
	zip@9.10.1
	zlib-rs@0.6.10
	zmij@1.0.23
	zopfli@0.8.4
	zune-core@0.5.5
	zune-jpeg@0.5.17
	zvariant@5.15.2
	zvariant_derive@5.15.1
	zvariant_utils@4.2.1
"
inherit cargo desktop
DESCRIPTION="Graphical frontend for ClamAV"
HOMEPAGE="https://clamui.com/"
SRC_URI="https://codeload.github.com/linx-systems/clamui/tar.gz/7dd9906044a897d75221682fdbdb4da9d47cd5d3 -> clamui-7dd9906044a897d75221682fdbdb4da9d47cd5d3.tar.gz
	https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-8.1.8.tgz -> clamui-npm-@babel-helper-string-parser-8.1.8.tgz
	https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-8.1.8.tgz -> clamui-npm-@babel-helper-validator-identifier-8.1.8.tgz
	https://registry.npmjs.org/@babel/parser/-/parser-8.1.9.tgz -> clamui-npm-@babel-parser-8.1.9.tgz
	https://registry.npmjs.org/@babel/types/-/types-8.1.8.tgz -> clamui-npm-@babel-types-8.1.8.tgz
	https://registry.npmjs.org/@oxc-project/types/-/types-0.163.0.tgz -> clamui-npm-@oxc-project-types-0.163.0.tgz
	https://registry.npmjs.org/@rolldown/binding-android-arm-eabi/-/binding-android-arm-eabi-1.5.1.tgz -> clamui-npm-@rolldown-binding-android-arm-eabi-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.5.1.tgz -> clamui-npm-@rolldown-binding-android-arm64-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.5.1.tgz -> clamui-npm-@rolldown-binding-darwin-arm64-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.5.1.tgz -> clamui-npm-@rolldown-binding-darwin-x64-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.5.1.tgz -> clamui-npm-@rolldown-binding-freebsd-x64-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.5.1.tgz -> clamui-npm-@rolldown-binding-linux-arm-gnueabihf-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.5.1.tgz -> clamui-npm-@rolldown-binding-linux-arm64-gnu-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.5.1.tgz -> clamui-npm-@rolldown-binding-linux-arm64-musl-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.5.1.tgz -> clamui-npm-@rolldown-binding-linux-ppc64-gnu-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.5.1.tgz -> clamui-npm-@rolldown-binding-linux-s390x-gnu-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.5.1.tgz -> clamui-npm-@rolldown-binding-linux-x64-gnu-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.5.1.tgz -> clamui-npm-@rolldown-binding-linux-x64-musl-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.5.1.tgz -> clamui-npm-@rolldown-binding-openharmony-arm64-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-wasm32-wasi/-/binding-wasm32-wasi-1.5.1.tgz -> clamui-npm-@rolldown-binding-wasm32-wasi-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.5.1.tgz -> clamui-npm-@rolldown-binding-win32-arm64-msvc-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.5.1.tgz -> clamui-npm-@rolldown-binding-win32-x64-msvc-1.5.1.tgz
	https://registry.npmjs.org/@rolldown/pluginutils/-/pluginutils-1.1.2.tgz -> clamui-npm-@rolldown-pluginutils-1.1.2.tgz
	https://registry.npmjs.org/@tauri-apps/api/-/api-2.13.0.tgz -> clamui-npm-@tauri-apps-api-2.13.0.tgz
	https://registry.npmjs.org/@tauri-apps/cli-darwin-arm64/-/cli-darwin-arm64-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-darwin-arm64-2.13.1.tgz
	https://registry.npmjs.org/@tauri-apps/cli-darwin-x64/-/cli-darwin-x64-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-darwin-x64-2.13.1.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-arm-gnueabihf/-/cli-linux-arm-gnueabihf-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-linux-arm-gnueabihf-2.13.1.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-arm64-gnu/-/cli-linux-arm64-gnu-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-linux-arm64-gnu-2.13.1.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-arm64-musl/-/cli-linux-arm64-musl-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-linux-arm64-musl-2.13.1.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-riscv64-gnu/-/cli-linux-riscv64-gnu-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-linux-riscv64-gnu-2.13.1.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-x64-gnu/-/cli-linux-x64-gnu-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-linux-x64-gnu-2.13.1.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-x64-musl/-/cli-linux-x64-musl-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-linux-x64-musl-2.13.1.tgz
	https://registry.npmjs.org/@tauri-apps/cli-win32-arm64-msvc/-/cli-win32-arm64-msvc-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-win32-arm64-msvc-2.13.1.tgz
	https://registry.npmjs.org/@tauri-apps/cli-win32-ia32-msvc/-/cli-win32-ia32-msvc-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-win32-ia32-msvc-2.13.1.tgz
	https://registry.npmjs.org/@tauri-apps/cli-win32-x64-msvc/-/cli-win32-x64-msvc-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-win32-x64-msvc-2.13.1.tgz
	https://registry.npmjs.org/@tauri-apps/cli/-/cli-2.13.1.tgz -> clamui-npm-@tauri-apps-cli-2.13.1.tgz
	https://registry.npmjs.org/@types/react-dom/-/react-dom-19.3.0.tgz -> clamui-npm-@types-react-dom-19.3.0.tgz
	https://registry.npmjs.org/@types/react/-/react-19.3.4.tgz -> clamui-npm-@types-react-19.3.4.tgz
	https://registry.npmjs.org/@typescript/typescript-aix-ppc64/-/typescript-aix-ppc64-7.1.2.tgz -> clamui-npm-@typescript-typescript-aix-ppc64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-android-arm64/-/typescript-android-arm64-7.1.2.tgz -> clamui-npm-@typescript-typescript-android-arm64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-darwin-arm64/-/typescript-darwin-arm64-7.1.2.tgz -> clamui-npm-@typescript-typescript-darwin-arm64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-darwin-x64/-/typescript-darwin-x64-7.1.2.tgz -> clamui-npm-@typescript-typescript-darwin-x64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-freebsd-arm64/-/typescript-freebsd-arm64-7.1.2.tgz -> clamui-npm-@typescript-typescript-freebsd-arm64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-freebsd-x64/-/typescript-freebsd-x64-7.1.2.tgz -> clamui-npm-@typescript-typescript-freebsd-x64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-arm/-/typescript-linux-arm-7.1.2.tgz -> clamui-npm-@typescript-typescript-linux-arm-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-arm64/-/typescript-linux-arm64-7.1.2.tgz -> clamui-npm-@typescript-typescript-linux-arm64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-loong64/-/typescript-linux-loong64-7.1.2.tgz -> clamui-npm-@typescript-typescript-linux-loong64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-mips64el/-/typescript-linux-mips64el-7.1.2.tgz -> clamui-npm-@typescript-typescript-linux-mips64el-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-ppc64/-/typescript-linux-ppc64-7.1.2.tgz -> clamui-npm-@typescript-typescript-linux-ppc64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-riscv64/-/typescript-linux-riscv64-7.1.2.tgz -> clamui-npm-@typescript-typescript-linux-riscv64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-s390x/-/typescript-linux-s390x-7.1.2.tgz -> clamui-npm-@typescript-typescript-linux-s390x-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-x64/-/typescript-linux-x64-7.1.2.tgz -> clamui-npm-@typescript-typescript-linux-x64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-netbsd-arm64/-/typescript-netbsd-arm64-7.1.2.tgz -> clamui-npm-@typescript-typescript-netbsd-arm64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-netbsd-x64/-/typescript-netbsd-x64-7.1.2.tgz -> clamui-npm-@typescript-typescript-netbsd-x64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-openbsd-arm64/-/typescript-openbsd-arm64-7.1.2.tgz -> clamui-npm-@typescript-typescript-openbsd-arm64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-openbsd-x64/-/typescript-openbsd-x64-7.1.2.tgz -> clamui-npm-@typescript-typescript-openbsd-x64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-sunos-x64/-/typescript-sunos-x64-7.1.2.tgz -> clamui-npm-@typescript-typescript-sunos-x64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-win32-arm64/-/typescript-win32-arm64-7.1.2.tgz -> clamui-npm-@typescript-typescript-win32-arm64-7.1.2.tgz
	https://registry.npmjs.org/@typescript/typescript-win32-x64/-/typescript-win32-x64-7.1.2.tgz -> clamui-npm-@typescript-typescript-win32-x64-7.1.2.tgz
	https://registry.npmjs.org/@vitejs/plugin-react/-/plugin-react-6.3.1.tgz -> clamui-npm-@vitejs-plugin-react-6.3.1.tgz
	https://registry.npmjs.org/csstype/-/csstype-3.2.3.tgz -> clamui-npm-csstype-3.2.3.tgz
	https://registry.npmjs.org/detect-libc/-/detect-libc-2.1.2.tgz -> clamui-npm-detect-libc-2.1.2.tgz
	https://registry.npmjs.org/fdir/-/fdir-6.5.0.tgz -> clamui-npm-fdir-6.5.0.tgz
	https://registry.npmjs.org/fsevents/-/fsevents-2.3.3.tgz -> clamui-npm-fsevents-2.3.3.tgz
	https://registry.npmjs.org/lightningcss-android-arm64/-/lightningcss-android-arm64-1.33.0.tgz -> clamui-npm-lightningcss-android-arm64-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-darwin-arm64/-/lightningcss-darwin-arm64-1.33.0.tgz -> clamui-npm-lightningcss-darwin-arm64-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-darwin-x64/-/lightningcss-darwin-x64-1.33.0.tgz -> clamui-npm-lightningcss-darwin-x64-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-freebsd-x64/-/lightningcss-freebsd-x64-1.33.0.tgz -> clamui-npm-lightningcss-freebsd-x64-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-linux-arm-gnueabihf/-/lightningcss-linux-arm-gnueabihf-1.33.0.tgz -> clamui-npm-lightningcss-linux-arm-gnueabihf-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-linux-arm64-gnu/-/lightningcss-linux-arm64-gnu-1.33.0.tgz -> clamui-npm-lightningcss-linux-arm64-gnu-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-linux-arm64-musl/-/lightningcss-linux-arm64-musl-1.33.0.tgz -> clamui-npm-lightningcss-linux-arm64-musl-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-linux-x64-gnu/-/lightningcss-linux-x64-gnu-1.33.0.tgz -> clamui-npm-lightningcss-linux-x64-gnu-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-linux-x64-musl/-/lightningcss-linux-x64-musl-1.33.0.tgz -> clamui-npm-lightningcss-linux-x64-musl-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-win32-arm64-msvc/-/lightningcss-win32-arm64-msvc-1.33.0.tgz -> clamui-npm-lightningcss-win32-arm64-msvc-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-win32-x64-msvc/-/lightningcss-win32-x64-msvc-1.33.0.tgz -> clamui-npm-lightningcss-win32-x64-msvc-1.33.0.tgz
	https://registry.npmjs.org/lightningcss/-/lightningcss-1.33.0.tgz -> clamui-npm-lightningcss-1.33.0.tgz
	https://registry.npmjs.org/nanoid/-/nanoid-3.3.20.tgz -> clamui-npm-nanoid-3.3.20.tgz
	https://registry.npmjs.org/napi-windows-process-start-time/-/napi-windows-process-start-time-0.1.0.tgz -> clamui-npm-napi-windows-process-start-time-0.1.0.tgz
	https://registry.npmjs.org/picocolors/-/picocolors-1.1.1.tgz -> clamui-npm-picocolors-1.1.1.tgz
	https://registry.npmjs.org/picomatch/-/picomatch-4.0.7.tgz -> clamui-npm-picomatch-4.0.7.tgz
	https://registry.npmjs.org/postcss/-/postcss-8.5.35.tgz -> clamui-npm-postcss-8.5.35.tgz
	https://registry.npmjs.org/react-dom/-/react-dom-19.3.1.tgz -> clamui-npm-react-dom-19.3.1.tgz
	https://registry.npmjs.org/react/-/react-19.3.1.tgz -> clamui-npm-react-19.3.1.tgz
	https://registry.npmjs.org/rolldown/-/rolldown-1.5.1.tgz -> clamui-npm-rolldown-1.5.1.tgz
	https://registry.npmjs.org/scheduler/-/scheduler-0.28.0.tgz -> clamui-npm-scheduler-0.28.0.tgz
	https://registry.npmjs.org/source-map-js/-/source-map-js-1.3.0.tgz -> clamui-npm-source-map-js-1.3.0.tgz
	https://registry.npmjs.org/tinyglobby/-/tinyglobby-0.2.17.tgz -> clamui-npm-tinyglobby-0.2.17.tgz
	https://registry.npmjs.org/typescript/-/typescript-7.1.2.tgz -> clamui-npm-typescript-7.1.2.tgz
	https://registry.npmjs.org/vite/-/vite-8.4.4.tgz -> clamui-npm-vite-8.4.4.tgz
	${CARGO_CRATE_URIS}"
S="${WORKDIR}/clamui-7dd9906044a897d75221682fdbdb4da9d47cd5d3"
LICENSE="MIT"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD Boost-1.0
	CDLA-Permissive-2.0 ISC MIT MPL-2.0 Unicode-3.0 Unlicense ZLIB
"
SLOT="0"
KEYWORDS="~amd64"
DEPEND="x11-libs/gtk+:3 net-libs/webkit-gtk:4.1 dev-libs/openssl:="
RDEPEND="${DEPEND} app-antivirus/clamav[clamapp] sys-auth/polkit"
BDEPEND="virtual/pkgconfig >=net-libs/nodejs-24 sys-apps/yarn"
src_unpack() {
	local ARCHIVE_NAME A_WITHOUT_NPM= ORIGINAL_A=${A}
	mkdir -p "${WORKDIR}/yarn-mirror" || die
	for ARCHIVE_NAME in ${ORIGINAL_A}; do
		case ${ARCHIVE_NAME} in
			clamui-npm-*) cp -- "${DISTDIR}/${ARCHIVE_NAME}" "${WORKDIR}/yarn-mirror/${ARCHIVE_NAME#clamui-npm-}" || die ;;
			*) A_WITHOUT_NPM+=" ${ARCHIVE_NAME}" ;;
		esac
	done
	local A=${A_WITHOUT_NPM}
	cargo_src_unpack
}
src_compile() {
	cd desktop || die
	printf "yarn-offline-mirror \"%s\"\nyarn-offline-mirror-pruning false\n" "${WORKDIR}/yarn-mirror" > .yarnrc || die
	yarn install --offline --frozen-lockfile --ignore-scripts --non-interactive --cache-folder "${T}/yarn-cache" || die
	yarn run check || die
	./node_modules/.bin/vite build || die
	cd "${S}" || die
	cargo_src_compile -p clamui -p clamui-core --bin clamui --bin clamui-scheduled-scan --bin clamui-apply-preferences
}
src_install() {
	dobin "$(cargo_target_dir)/clamui" "$(cargo_target_dir)/clamui-scheduled-scan" "$(cargo_target_dir)/clamui-apply-preferences"
	local APP_ID=io.github.linx_systems.ClamUI
	domenu "data/${APP_ID}.desktop"
	insinto /usr/share/polkit-1/actions
	doins "data/${APP_ID}.policy"
	newicon -s scalable "icons/${APP_ID}.svg" "${APP_ID}.svg"
	newicon -s 128 "icons/${APP_ID}.png" "${APP_ID}.png"
	insinto /usr/share/metainfo
	doins "data/${APP_ID}.metainfo.xml"
	einstalldocs
}
# Generator-identity: 0.7.0 7dd9906044a897d75221682fdbdb4da9d47cd5d3 a23fedade5f5cc5cda74f1ae89a0236fc3849cb5d1852ec74406019debd666af
