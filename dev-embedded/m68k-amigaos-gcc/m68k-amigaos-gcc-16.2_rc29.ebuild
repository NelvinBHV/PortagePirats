# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

TOP_COMMIT="ee99aa5dc74636e88d5d6eb60006e05ef10f17bd"
AMIGAPORTS="https://github.com/AmigaPorts"

DESCRIPTION="Complete GCC cross-development toolchain for classic m68k AmigaOS"
HOMEPAGE="https://github.com/AmigaPorts/m68k-amigaos-gcc"
SRC_URI="
	${AMIGAPORTS}/m68k-amigaos-gcc/archive/${TOP_COMMIT}.tar.gz -> ${PN}-${PV}-sources-ee99aa5dc74636e88d5d6eb60006e05ef10f17bd.tar.gz
	${AMIGAPORTS}/amiga-netinclude/archive/0d69ed68706c477726ca9c1a18f18779070fb4a8.tar.gz -> ${PN}-${PV}-amiga-netinclude-0d69ed68706c477726ca9c1a18f18779070fb4a8.tar.gz
	${AMIGAPORTS}/binutils-gdb/archive/0f83cca59cfa3c82f19dfc48ca78c458ba57757d.tar.gz -> ${PN}-${PV}-binutils-0f83cca59cfa3c82f19dfc48ca78c458ba57757d.tar.gz
	${AMIGAPORTS}/clib2/archive/61ed33b6ae0203b85b173a655172b40d1c84fbf6.tar.gz -> ${PN}-${PV}-clib2-61ed33b6ae0203b85b173a655172b40d1c84fbf6.tar.gz
	${AMIGAPORTS}/fd2pragma/archive/351b3b9d6eb3afeac9cc28343c08643324770f54.tar.gz -> ${PN}-${PV}-fd2pragma-351b3b9d6eb3afeac9cc28343c08643324770f54.tar.gz
	${AMIGAPORTS}/flexcat/archive/ef1598d734fe73bc4e1d8be6b273263567b1b33c.tar.gz -> ${PN}-${PV}-flexcat-ef1598d734fe73bc4e1d8be6b273263567b1b33c.tar.gz
	${AMIGAPORTS}/gcc/archive/f4252cbc0ea96288c3b23c0339ebf3bc833ba3ac.tar.gz -> ${PN}-${PV}-gcc-f4252cbc0ea96288c3b23c0339ebf3bc833ba3ac.tar.gz
	${AMIGAPORTS}/ira/archive/bb7c11384a32c409341fdb0d16d715b7959a0290.tar.gz -> ${PN}-${PV}-ira-bb7c11384a32c409341fdb0d16d715b7959a0290.tar.gz
	${AMIGAPORTS}/ixemul/archive/0d45445267cd6969c3473fe6f7feea0557e625fe.tar.gz -> ${PN}-${PV}-ixemul-0d45445267cd6969c3473fe6f7feea0557e625fe.tar.gz
	${AMIGAPORTS}/lha/archive/979815dc8699a9c5018de067946737c83ec6f697.tar.gz -> ${PN}-${PV}-lha-979815dc8699a9c5018de067946737c83ec6f697.tar.gz
	${AMIGAPORTS}/libc-test/archive/f171934890caaccdb93b6afe0f7362488e09029b.tar.gz -> ${PN}-${PV}-libc-test-f171934890caaccdb93b6afe0f7362488e09029b.tar.gz
	${AMIGAPORTS}/libdebug/archive/76c7dbfeaac79516117dc810e3ba9b34d5f54a69.tar.gz -> ${PN}-${PV}-libdebug-76c7dbfeaac79516117dc810e3ba9b34d5f54a69.tar.gz
	${AMIGAPORTS}/libnix/archive/796f3c373458d8cc59c6f7dc679d95da3c2ca403.tar.gz -> ${PN}-${PV}-libnix-796f3c373458d8cc59c6f7dc679d95da3c2ca403.tar.gz
	${AMIGAPORTS}/newlib-cygwin/archive/2fa03968945dfdcfbb2281df4a7b9cd5176c9353.tar.gz -> ${PN}-${PV}-newlib-cygwin-2fa03968945dfdcfbb2281df4a7b9cd5176c9353.tar.gz
	${AMIGAPORTS}/sfdc/archive/20f180e3518de8f45fe4ef1f8d92fd7c97138e97.tar.gz -> ${PN}-${PV}-sfdc-20f180e3518de8f45fe4ef1f8d92fd7c97138e97.tar.gz
	${AMIGAPORTS}/vasm/archive/de93f7dd067001532cff663730133601edb274cb.tar.gz -> ${PN}-${PV}-vasm-de93f7dd067001532cff663730133601edb274cb.tar.gz
	${AMIGAPORTS}/vbcc/archive/37301d148f6e34526b08855f5665d9dc1df4089e.tar.gz -> ${PN}-${PV}-vbcc-37301d148f6e34526b08855f5665d9dc1df4089e.tar.gz
	${AMIGAPORTS}/vlink/archive/ce46ccfda0e30eda5b12b9a5d0259d8eaefdefe9.tar.gz -> ${PN}-${PV}-vlink-ce46ccfda0e30eda5b12b9a5d0259d8eaefdefe9.tar.gz
	${AMIGAPORTS}/aros-stuff/archive/622d69af242de28fcb840d3bd0caf44b0e01b5f6.tar.gz -> ${PN}-${PV}-aros-stuff-622d69af242de28fcb840d3bd0caf44b0e01b5f6.tar.gz
	https://gcc.gnu.org/pub/gcc/infrastructure/gmp-6.2.1.tar.bz2 -> ${PN}-${PV}-gmp-6.2.1.tar.bz2
	https://gcc.gnu.org/pub/gcc/infrastructure/mpc-1.2.1.tar.gz -> ${PN}-${PV}-mpc-1.2.1.tar.gz
	https://gcc.gnu.org/pub/gcc/infrastructure/mpfr-4.1.0.tar.bz2 -> ${PN}-${PV}-mpfr-4.1.0.tar.bz2
	https://aminet.net/dev/misc/NDK3.2.lha -> ${PN}-${PV}-NDK3.2.lha
	https://aminet.net/dev/c/vbcc_target_m68k-amiga.lha -> ${PN}-${PV}-vbcc_target_m68k-amigaos.lha
	https://aminet.net/dev/c/vbcc_target_m68k-kick13.lha -> ${PN}-${PV}-vbcc_target_m68k-kick13.lha
	https://github.com/madler/zlib/releases/download/v1.4/zlib-1.4.tar.gz -> ${PN}-${PV}-zlib-1.4.tar.gz
	https://sourceforge.net/projects/libpng/files/libpng16/1.6.58/libpng-1.6.58.tar.xz -> ${PN}-${PV}-libpng-1.6.58.tar.xz
	https://downloads.sourceforge.net/project/freetype/freetype2/2.12.1/freetype-2.12.1.tar.xz -> ${PN}-${PV}-freetype-2.12.1.tar.xz
	https://github.com/sidick/volamos/releases/download/v0.27.0/volamos-v0.27.0-x86_64-unknown-linux-musl.tar.gz -> ${PN}-${PV}-volamos-v0.27.0-x86_64-unknown-linux-musl.tar.gz
	https://github.com/sidick/volamos/releases/download/v0.27.0/volamos-v0.27.0-aarch64-unknown-linux-musl.tar.gz -> ${PN}-${PV}-volamos-v0.27.0-aarch64-unknown-linux-musl.tar.gz
	https://github.com/sidick/volamos/releases/download/v0.27.0/volamos-v0.27.0-aarch64-apple-darwin.tar.gz -> ${PN}-${PV}-volamos-v0.27.0-aarch64-apple-darwin.tar.gz
"
S="${WORKDIR}/m68k-amigaos-gcc-${TOP_COMMIT}"

LICENSE="GPL-2+ LGPL-2+ MPL-2.0 MIT BSD public-domain"
SLOT="0"
KEYWORDS="amd64"
IUSE="+threads"
RESTRICT="mirror strip test"

RDEPEND="
	dev-libs/gmp:0=
	dev-libs/mpc:0=
	dev-libs/mpfr:0=
	sys-libs/ncurses:0=
	sys-libs/readline:0=
"
DEPEND="${RDEPEND}"
BDEPEND="
	app-arch/lha
	dev-build/autoconf
	dev-build/automake
	dev-build/make
	sys-apps/gawk
	sys-apps/texinfo
	sys-devel/gettext
	sys-devel/bison
	sys-devel/flex
	sys-devel/gcc
	sys-devel/patch
	sys-process/procps
	net-misc/rsync
"

MODULE_SOURCES=(
	"amiga-netinclude|amiga-netinclude|0d69ed68706c477726ca9c1a18f18779070fb4a8"
	"binutils|binutils-gdb|0f83cca59cfa3c82f19dfc48ca78c458ba57757d"
	"clib2|clib2|61ed33b6ae0203b85b173a655172b40d1c84fbf6"
	"fd2pragma|fd2pragma|351b3b9d6eb3afeac9cc28343c08643324770f54"
	"flexcat|flexcat|ef1598d734fe73bc4e1d8be6b273263567b1b33c"
	"gcc|gcc|f4252cbc0ea96288c3b23c0339ebf3bc833ba3ac"
	"ira|ira|bb7c11384a32c409341fdb0d16d715b7959a0290"
	"ixemul|ixemul|0d45445267cd6969c3473fe6f7feea0557e625fe"
	"lha|lha|979815dc8699a9c5018de067946737c83ec6f697"
	"libc-test|libc-test|f171934890caaccdb93b6afe0f7362488e09029b"
	"libdebug|libdebug|76c7dbfeaac79516117dc810e3ba9b34d5f54a69"
	"libnix|libnix|796f3c373458d8cc59c6f7dc679d95da3c2ca403"
	"newlib-cygwin|newlib-cygwin|2fa03968945dfdcfbb2281df4a7b9cd5176c9353"
	"sfdc|sfdc|20f180e3518de8f45fe4ef1f8d92fd7c97138e97"
	"vasm|vasm|de93f7dd067001532cff663730133601edb274cb"
	"vbcc|vbcc|37301d148f6e34526b08855f5665d9dc1df4089e"
	"vlink|vlink|ce46ccfda0e30eda5b12b9a5d0259d8eaefdefe9"
	"aros-stuff|aros-stuff|622d69af242de28fcb840d3bd0caf44b0e01b5f6"
)

src_unpack() {
	unpack "${PN}-${PV}-sources-${TOP_COMMIT}.tar.gz"
	mkdir -p "${S}/projects" "${S}/download" || die
	# Archives have no Git metadata. Supply upstream's supported manifest input.
	printf '# m68k-amigaos-gcc %s %s\n' "${AMIGAPORTS}/m68k-amigaos-gcc" "${TOP_COMMIT}" > "${S}/portage-source-manifest" || die

	local ENTRY MODULE MODULE_REPOSITORY MODULE_COMMIT
	for ENTRY in "${MODULE_SOURCES[@]}"; do
		IFS='|' read -r MODULE MODULE_REPOSITORY MODULE_COMMIT <<< "${ENTRY}" || die "Invalid module source entry"
		[[ ${MODULE_COMMIT} =~ ^[0-9a-f]{40}$ ]] || die "Invalid module commit"
		unpack "${PN}-${PV}-${MODULE}-${MODULE_COMMIT}.tar.gz"
		mv "${WORKDIR}/${MODULE_REPOSITORY}-${MODULE_COMMIT}" "${S}/projects/${MODULE}" || die
		printf '%s %s %s\n' "${MODULE}" "${AMIGAPORTS}/${MODULE_REPOSITORY}" "${MODULE_COMMIT}" >> "${S}/portage-source-manifest" || die
	done

	cp "${DISTDIR}/${PN}-${PV}-gmp-6.2.1.tar.bz2" "${S}/download/gmp-6.2.1.tar.bz2" || die
	printf "%s  %s\n" "eae9326beb4158c386e39a356818031bd28f3124cf915f8c5b1dc4c7a36b4d7c" "${S}/download/gmp-6.2.1.tar.bz2" | sha256sum -c - || die
	cp "${DISTDIR}/${PN}-${PV}-mpc-1.2.1.tar.gz" "${S}/download/mpc-1.2.1.tar.gz" || die
	printf "%s  %s\n" "17503d2c395dfcf106b622dc142683c1199431d095367c6aacba6eec30340459" "${S}/download/mpc-1.2.1.tar.gz" | sha256sum -c - || die
	cp "${DISTDIR}/${PN}-${PV}-mpfr-4.1.0.tar.bz2" "${S}/download/mpfr-4.1.0.tar.bz2" || die
	printf "%s  %s\n" "feced2d430dd5a97805fa289fed3fc8ff2b094c02d05287fd6133e7f1f0ec926" "${S}/download/mpfr-4.1.0.tar.bz2" | sha256sum -c - || die
	cp "${DISTDIR}/${PN}-${PV}-NDK3.2.lha" "${S}/download/NDK3.2.lha" || die
	printf "%s  %s\n" "96cabd4ad683dced632e147bf86dee0f50dcb1254386216c25c362916a6409bb" "${S}/download/NDK3.2.lha" | sha256sum -c - || die
	cp "${DISTDIR}/${PN}-${PV}-vbcc_target_m68k-amigaos.lha" "${S}/download/vbcc_target_m68k-amigaos.lha" || die
	printf "%s  %s\n" "ec734d7115359cdb5d1c70349284ecbd5712ef47e8bc28d4150117c6f8c73289" "${S}/download/vbcc_target_m68k-amigaos.lha" | sha256sum -c - || die
	cp "${DISTDIR}/${PN}-${PV}-vbcc_target_m68k-kick13.lha" "${S}/download/vbcc_target_m68k-kick13.lha" || die
	printf "%s  %s\n" "8815948604eb50ec8b82d4fd2c9d673f5ec59a6623778edfcb29a7df608ea711" "${S}/download/vbcc_target_m68k-kick13.lha" | sha256sum -c - || die
	cp "${DISTDIR}/${PN}-${PV}-zlib-1.4.tar.gz" "${S}/download/zlib-1.4.tar.gz" || die
	printf "%s  %s\n" "02dd159783677a749c04adbdd02b55b8a2bcc7e054f51b76b549199a916ad584" "${S}/download/zlib-1.4.tar.gz" | sha256sum -c - || die
	cp "${DISTDIR}/${PN}-${PV}-libpng-1.6.58.tar.xz" "${S}/download/libpng-1.6.58.tar.xz" || die
	printf "%s  %s\n" "28eb403f51f0f7405249132cecfe82ea5c0ef97f1b32c5a65828814ae0d34775" "${S}/download/libpng-1.6.58.tar.xz" | sha256sum -c - || die
	cp "${DISTDIR}/${PN}-${PV}-freetype-2.12.1.tar.xz" "${S}/download/freetype-2.12.1.tar.xz" || die
	printf "%s  %s\n" "4766f20157cc4cf0cd292f80bf917f92d1c439b243ac3018debf6b9140c41a7f" "${S}/download/freetype-2.12.1.tar.xz" | sha256sum -c - || die
	cp "${DISTDIR}/${PN}-${PV}-volamos-v0.27.0-x86_64-unknown-linux-musl.tar.gz" "${S}/download/volamos-v0.27.0-x86_64-unknown-linux-musl.tar.gz" || die
	printf "%s  %s\n" "70ab88516b7e881683042d8873013e020e84668ed82c79e213f3b1d70ac0b16d" "${S}/download/volamos-v0.27.0-x86_64-unknown-linux-musl.tar.gz" | sha256sum -c - || die
	cp "${DISTDIR}/${PN}-${PV}-volamos-v0.27.0-aarch64-unknown-linux-musl.tar.gz" "${S}/download/volamos-v0.27.0-aarch64-unknown-linux-musl.tar.gz" || die
	printf "%s  %s\n" "c95018150672ff7afacd5b54dac275ebcc7e2801d4ff254abf3944008e4b589b" "${S}/download/volamos-v0.27.0-aarch64-unknown-linux-musl.tar.gz" | sha256sum -c - || die
	cp "${DISTDIR}/${PN}-${PV}-volamos-v0.27.0-aarch64-apple-darwin.tar.gz" "${S}/download/volamos-v0.27.0-aarch64-apple-darwin.tar.gz" || die
	printf "%s  %s\n" "3e40dcb71c6754fbc53e2211ee7cc6b0e6b4936c9fc697627675ccb1e344681e" "${S}/download/volamos-v0.27.0-aarch64-apple-darwin.tar.gz" | sha256sum -c - || die
}

src_prepare() {
	default

	# These patches are normally applied by upstream's clone recipes. Since
	# Portage already supplied every source tree, apply them explicitly.
	local ENTRY MODULE MODULE_REPOSITORY MODULE_COMMIT PATCH_FILE RELATIVE
	for ENTRY in "${MODULE_SOURCES[@]}"; do
		IFS='|' read -r MODULE MODULE_REPOSITORY MODULE_COMMIT <<< "${ENTRY}" || die "Invalid module source entry"
		[[ ${MODULE_COMMIT} =~ ^[0-9a-f]{40}$ ]] || die "Invalid module commit"
		[[ -d patches/${MODULE} ]] || continue
		while IFS= read -r -d '' PATCH_FILE; do
			RELATIVE=${PATCH_FILE#patches/}
			patch -N "projects/${RELATIVE%.diff}" "${PATCH_FILE}" || die
		done < <(find "patches/${MODULE}" -type f -name '*.diff' -print0)
	done

	# libpthread is target code. Pass target flags through the environment so
	# its Makefile can still append -noixemul and its source include path.
	sed -i '/"make libpthread"/s/&& $(MAKE) -f \(Makefile\.\(gcc6\|m68k-amigaos\)\) $(L2)/\&\& CFLAGS="$(CFLAGS_FOR_TARGET)" $(MAKE) -f \1 $(L2)/' Makefile || die

	touch -t 0001010000 projects/libdebug/configure.ac || die
}

src_compile() {
	local BUILD_PREFIX="${WORKDIR}/amiga-prefix"

	# LHA is upstream's installation target, not the host unpacker. Keep its
	# default below PREFIX; use Gentoo's lha for extraction and suppress only
	# the prerequisite that would build the bundled host tool.
	# Portage exports ABI=amd64 on this host. GCC's bundled GMP interprets ABI
	# itself and only accepts "standard", so do not leak Gentoo's ABI setting
	# into the upstream build.
	unset ABI
	emake \
		PREFIX="${BUILD_PREFIX}" \
		MANIFEST="${S}/portage-source-manifest" \
		LHA_PREREQ= \
		LHA_FOR_BUILD=/usr/bin/lha \
		THREADS="$(usex threads amigaos no)" \
		PACKAGE_VERSION="${PV/_/-}" \
		VERBOSE=1 \
		all
}

src_install() {
	local BUILD_PREFIX="${WORKDIR}/amiga-prefix"

	dodir /opt
	cp -a "${BUILD_PREFIX}" "${ED}/opt/amiga" || die

	# GCC is relocatable when its internal directory layout stays intact. Fix
	# generated text configuration files that still contain the staging path.
	while IFS= read -r -d '' BUILD_FILE; do
		sed -i "s|${BUILD_PREFIX}|/opt/amiga|g" "${BUILD_FILE}" || die
	done < <(grep -IlRZ -- "${BUILD_PREFIX}" "${ED}/opt/amiga" || true)

	newenvd - 60m68k-amigaos-gcc <<-EOF
		PATH=/opt/amiga/bin
		ROOTPATH=/opt/amiga/bin
	EOF

	dodoc README.md COPYING-THIRD-PARTY.md
}

pkg_postinst() {
	einfo "Run env-update and start a new shell before using m68k-amigaos-gcc."
	einfo "The complete cross toolchain is installed below /opt/amiga."
}
