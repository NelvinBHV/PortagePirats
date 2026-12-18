EAPI=8
inherit go-env go-module

DESCRIPTION="Scanner for vulnerabilities and misconfigurations"
HOMEPAGE="https://github.com/anchore/grype"
GRYPE_COMMIT="f28c64817b91de352e6ecc6e90303b644c627b70"
GRYPE_GO_PROXY="https://proxy.golang.org"
SRC_URI="
	https://codeload.github.com/anchore/grype/tar.gz/${GRYPE_COMMIT}
		-> ${P}-${GRYPE_COMMIT}.tar.gz
	${GRYPE_GO_PROXY}/cel.dev/expr/@v/v0.25.3.mod
		-> grype-go-cel.dev%2Fexpr%2F@v%2Fv0.25.3.mod
	${GRYPE_GO_PROXY}/cel.dev/expr/@v/v0.25.3.zip
		-> grype-go-cel.dev%2Fexpr%2F@v%2Fv0.25.3.zip
	${GRYPE_GO_PROXY}/cloud.google.com/go/@v/v0.123.0.mod
		-> grype-go-cloud.google.com%2Fgo%2F@v%2Fv0.123.0.mod
	${GRYPE_GO_PROXY}/cloud.google.com/go/@v/v0.123.0.zip
		-> grype-go-cloud.google.com%2Fgo%2F@v%2Fv0.123.0.zip
	${GRYPE_GO_PROXY}/cloud.google.com/go/auth/@v/v0.23.3.mod
		-> grype-go-cloud.google.com%2Fgo%2Fauth%2F@v%2Fv0.23.3.mod
	${GRYPE_GO_PROXY}/cloud.google.com/go/auth/@v/v0.23.3.zip
		-> grype-go-cloud.google.com%2Fgo%2Fauth%2F@v%2Fv0.23.3.zip
	${GRYPE_GO_PROXY}/cloud.google.com/go/auth/oauth2adapt/@v/v0.2.8.mod
		-> grype-go-cloud.google.com%2Fgo%2Fauth%2Foauth2adapt%2F@v%2Fv0.2.8.mod
	${GRYPE_GO_PROXY}/cloud.google.com/go/auth/oauth2adapt/@v/v0.2.8.zip
		-> grype-go-cloud.google.com%2Fgo%2Fauth%2Foauth2adapt%2F@v%2Fv0.2.8.zip
	${GRYPE_GO_PROXY}/cloud.google.com/go/compute/metadata/@v/v0.9.1.mod
		-> grype-go-cloud.google.com%2Fgo%2Fcompute%2Fmetadata%2F@v%2Fv0.9.1.mod
	${GRYPE_GO_PROXY}/cloud.google.com/go/compute/metadata/@v/v0.9.1.zip
		-> grype-go-cloud.google.com%2Fgo%2Fcompute%2Fmetadata%2F@v%2Fv0.9.1.zip
	${GRYPE_GO_PROXY}/cloud.google.com/go/iam/@v/v1.12.0.mod
		-> grype-go-cloud.google.com%2Fgo%2Fiam%2F@v%2Fv1.12.0.mod
	${GRYPE_GO_PROXY}/cloud.google.com/go/iam/@v/v1.12.0.zip
		-> grype-go-cloud.google.com%2Fgo%2Fiam%2F@v%2Fv1.12.0.zip
	${GRYPE_GO_PROXY}/cloud.google.com/go/monitoring/@v/v1.30.0.mod
		-> grype-go-cloud.google.com%2Fgo%2Fmonitoring%2F@v%2Fv1.30.0.mod
	${GRYPE_GO_PROXY}/cloud.google.com/go/monitoring/@v/v1.30.0.zip
		-> grype-go-cloud.google.com%2Fgo%2Fmonitoring%2F@v%2Fv1.30.0.zip
	${GRYPE_GO_PROXY}/cloud.google.com/go/storage/@v/v1.68.0.mod
		-> grype-go-cloud.google.com%2Fgo%2Fstorage%2F@v%2Fv1.68.0.mod
	${GRYPE_GO_PROXY}/cloud.google.com/go/storage/@v/v1.68.0.zip
		-> grype-go-cloud.google.com%2Fgo%2Fstorage%2F@v%2Fv1.68.0.zip
	${GRYPE_GO_PROXY}/cyphar.com/go-pathrs/@v/v0.2.5.mod
		-> grype-go-cyphar.com%2Fgo-pathrs%2F@v%2Fv0.2.5.mod
	${GRYPE_GO_PROXY}/cyphar.com/go-pathrs/@v/v0.2.5.zip
		-> grype-go-cyphar.com%2Fgo-pathrs%2F@v%2Fv0.2.5.zip
	${GRYPE_GO_PROXY}/dario.cat/mergo/@v/v1.0.2.mod
		-> grype-go-dario.cat%2Fmergo%2F@v%2Fv1.0.2.mod
	${GRYPE_GO_PROXY}/dario.cat/mergo/@v/v1.0.2.zip
		-> grype-go-dario.cat%2Fmergo%2F@v%2Fv1.0.2.zip
	${GRYPE_GO_PROXY}/github.com/!burnt!sushi/toml/@v/v1.6.0.mod
		-> grype-go-github.com%2F!burnt!sushi%2Ftoml%2F@v%2Fv1.6.0.mod
	${GRYPE_GO_PROXY}/github.com/!burnt!sushi/toml/@v/v1.6.0.zip
		-> grype-go-github.com%2F!burnt!sushi%2Ftoml%2F@v%2Fv1.6.0.zip
	${GRYPE_GO_PROXY}/github.com/!cyclone!d!x/cyclonedx-go/@v/v0.12.0.mod
		-> grype-go-github.com%2F!cyclone!d!x%2Fcyclonedx-go%2F@v%2Fv0.12.0.mod
	${GRYPE_GO_PROXY}/github.com/!cyclone!d!x/cyclonedx-go/@v/v0.12.0.zip
		-> grype-go-github.com%2F!cyclone!d!x%2Fcyclonedx-go%2F@v%2Fv0.12.0.zip
	${GRYPE_GO_PROXY}/github.com/!data!dog/zstd/@v/v1.5.7.mod
		-> grype-go-github.com%2F!data!dog%2Fzstd%2F@v%2Fv1.5.7.mod
	${GRYPE_GO_PROXY}/github.com/!data!dog/zstd/@v/v1.5.7.zip
		-> grype-go-github.com%2F!data!dog%2Fzstd%2F@v%2Fv1.5.7.zip
	${GRYPE_GO_PROXY}/github.com/!google!cloud!platform/opentelemetry-operations-go/detectors/gcp/@v/v1.35.0.mod
		-> grype-go-github.com%2F!google!cloud!platform%2Fopentelemetry-operations-go%2Fdetectors%2Fgcp%2F@v%2Fv1.35.0.mod
	${GRYPE_GO_PROXY}/github.com/!google!cloud!platform/opentelemetry-operations-go/detectors/gcp/@v/v1.35.0.zip
		-> grype-go-github.com%2F!google!cloud!platform%2Fopentelemetry-operations-go%2Fdetectors%2Fgcp%2F@v%2Fv1.35.0.zip
	${GRYPE_GO_PROXY}/github.com/!google!cloud!platform/opentelemetry-operations-go/exporter/metric/@v/v0.57.0.mod
		-> grype-go-github.com%2F!google!cloud!platform%2Fopentelemetry-operations-go%2Fexporter%2Fmetric%2F@v%2Fv0.57.0.mod
	${GRYPE_GO_PROXY}/github.com/!google!cloud!platform/opentelemetry-operations-go/exporter/metric/@v/v0.57.0.zip
		-> grype-go-github.com%2F!google!cloud!platform%2Fopentelemetry-operations-go%2Fexporter%2Fmetric%2F@v%2Fv0.57.0.zip
	${GRYPE_GO_PROXY}/github.com/!google!cloud!platform/opentelemetry-operations-go/internal/resourcemapping/@v/v0.57.0.mod
		-> grype-go-github.com%2F!google!cloud!platform%2Fopentelemetry-operations-go%2Finternal%2Fresourcemapping%2F@v%2Fv0.57.0.mod
	${GRYPE_GO_PROXY}/github.com/!google!cloud!platform/opentelemetry-operations-go/internal/resourcemapping/@v/v0.57.0.zip
		-> grype-go-github.com%2F!google!cloud!platform%2Fopentelemetry-operations-go%2Finternal%2Fresourcemapping%2F@v%2Fv0.57.0.zip
	${GRYPE_GO_PROXY}/github.com/!intevation/gval/@v/v1.3.0.mod
		-> grype-go-github.com%2F!intevation%2Fgval%2F@v%2Fv1.3.0.mod
	${GRYPE_GO_PROXY}/github.com/!intevation/gval/@v/v1.3.0.zip
		-> grype-go-github.com%2F!intevation%2Fgval%2F@v%2Fv1.3.0.zip
	${GRYPE_GO_PROXY}/github.com/!intevation/jsonpath/@v/v0.2.1.mod
		-> grype-go-github.com%2F!intevation%2Fjsonpath%2F@v%2Fv0.2.1.mod
	${GRYPE_GO_PROXY}/github.com/!intevation/jsonpath/@v/v0.2.1.zip
		-> grype-go-github.com%2F!intevation%2Fjsonpath%2F@v%2Fv0.2.1.zip
	${GRYPE_GO_PROXY}/github.com/!masterminds/goutils/@v/v1.1.1.mod
		-> grype-go-github.com%2F!masterminds%2Fgoutils%2F@v%2Fv1.1.1.mod
	${GRYPE_GO_PROXY}/github.com/!masterminds/goutils/@v/v1.1.1.zip
		-> grype-go-github.com%2F!masterminds%2Fgoutils%2F@v%2Fv1.1.1.zip
	${GRYPE_GO_PROXY}/github.com/!masterminds/semver/v3/@v/v3.5.0.mod
		-> grype-go-github.com%2F!masterminds%2Fsemver%2Fv3%2F@v%2Fv3.5.0.mod
	${GRYPE_GO_PROXY}/github.com/!masterminds/semver/v3/@v/v3.5.0.zip
		-> grype-go-github.com%2F!masterminds%2Fsemver%2Fv3%2F@v%2Fv3.5.0.zip
	${GRYPE_GO_PROXY}/github.com/!masterminds/sprig/v3/@v/v3.3.0.mod
		-> grype-go-github.com%2F!masterminds%2Fsprig%2Fv3%2F@v%2Fv3.3.0.mod
	${GRYPE_GO_PROXY}/github.com/!masterminds/sprig/v3/@v/v3.3.0.zip
		-> grype-go-github.com%2F!masterminds%2Fsprig%2Fv3%2F@v%2Fv3.3.0.zip
	${GRYPE_GO_PROXY}/github.com/!microsoft/go-winio/@v/v0.6.3-0.20260930231756-f19d9717deb0.mod
		-> grype-go-github.com%2F!microsoft%2Fgo-winio%2F@v%2Fv0.6.3-0.20260930231756-f19d9717deb0.mod
	${GRYPE_GO_PROXY}/github.com/!microsoft/go-winio/@v/v0.6.3-0.20260930231756-f19d9717deb0.zip
		-> grype-go-github.com%2F!microsoft%2Fgo-winio%2F@v%2Fv0.6.3-0.20260930231756-f19d9717deb0.zip
	${GRYPE_GO_PROXY}/github.com/!microsoft/hcsshim/@v/v0.15.0-rc.4.mod
		-> grype-go-github.com%2F!microsoft%2Fhcsshim%2F@v%2Fv0.15.0-rc.4.mod
	${GRYPE_GO_PROXY}/github.com/!microsoft/hcsshim/@v/v0.15.0-rc.4.zip
		-> grype-go-github.com%2F!microsoft%2Fhcsshim%2F@v%2Fv0.15.0-rc.4.zip
	${GRYPE_GO_PROXY}/github.com/!one!of!one/xxhash/@v/v1.2.8.mod
		-> grype-go-github.com%2F!one!of!one%2Fxxhash%2F@v%2Fv1.2.8.mod
	${GRYPE_GO_PROXY}/github.com/!one!of!one/xxhash/@v/v1.2.8.zip
		-> grype-go-github.com%2F!one!of!one%2Fxxhash%2F@v%2Fv1.2.8.zip
	${GRYPE_GO_PROXY}/github.com/!proton!mail/go-crypto/@v/v1.5.2.mod
		-> grype-go-github.com%2F!proton!mail%2Fgo-crypto%2F@v%2Fv1.5.2.mod
	${GRYPE_GO_PROXY}/github.com/!proton!mail/go-crypto/@v/v1.5.2.zip
		-> grype-go-github.com%2F!proton!mail%2Fgo-crypto%2F@v%2Fv1.5.2.zip
	${GRYPE_GO_PROXY}/github.com/!s!t!a!r!r!y-!s/zip/@v/v0.2.3.mod
		-> grype-go-github.com%2F!s!t!a!r!r!y-!s%2Fzip%2F@v%2Fv0.2.3.mod
	${GRYPE_GO_PROXY}/github.com/!s!t!a!r!r!y-!s/zip/@v/v0.2.3.zip
		-> grype-go-github.com%2F!s!t!a!r!r!y-!s%2Fzip%2F@v%2Fv0.2.3.zip
	${GRYPE_GO_PROXY}/github.com/!vivid!cortex/ewma/@v/v1.2.0.mod
		-> grype-go-github.com%2F!vivid!cortex%2Fewma%2F@v%2Fv1.2.0.mod
	${GRYPE_GO_PROXY}/github.com/!vivid!cortex/ewma/@v/v1.2.0.zip
		-> grype-go-github.com%2F!vivid!cortex%2Fewma%2F@v%2Fv1.2.0.zip
	${GRYPE_GO_PROXY}/github.com/acarl005/stripansi/@v/v0.0.0-20180116102854-5a71ef0e047d.mod
		-> grype-go-github.com%2Facarl005%2Fstripansi%2F@v%2Fv0.0.0-20180116102854-5a71ef0e047d.mod
	${GRYPE_GO_PROXY}/github.com/acarl005/stripansi/@v/v0.0.0-20180116102854-5a71ef0e047d.zip
		-> grype-go-github.com%2Facarl005%2Fstripansi%2F@v%2Fv0.0.0-20180116102854-5a71ef0e047d.zip
	${GRYPE_GO_PROXY}/github.com/acobaugh/osrelease/@v/v0.1.0.mod
		-> grype-go-github.com%2Facobaugh%2Fosrelease%2F@v%2Fv0.1.0.mod
	${GRYPE_GO_PROXY}/github.com/acobaugh/osrelease/@v/v0.1.0.zip
		-> grype-go-github.com%2Facobaugh%2Fosrelease%2F@v%2Fv0.1.0.zip
	${GRYPE_GO_PROXY}/github.com/adrg/xdg/@v/v0.5.3.mod
		-> grype-go-github.com%2Fadrg%2Fxdg%2F@v%2Fv0.5.3.mod
	${GRYPE_GO_PROXY}/github.com/adrg/xdg/@v/v0.5.3.zip
		-> grype-go-github.com%2Fadrg%2Fxdg%2F@v%2Fv0.5.3.zip
	${GRYPE_GO_PROXY}/github.com/agext/levenshtein/@v/v1.2.3.mod
		-> grype-go-github.com%2Fagext%2Flevenshtein%2F@v%2Fv1.2.3.mod
	${GRYPE_GO_PROXY}/github.com/agext/levenshtein/@v/v1.2.3.zip
		-> grype-go-github.com%2Fagext%2Flevenshtein%2F@v%2Fv1.2.3.zip
	${GRYPE_GO_PROXY}/github.com/anchore/ar/@v/v0.1.0.mod
		-> grype-go-github.com%2Fanchore%2Far%2F@v%2Fv0.1.0.mod
	${GRYPE_GO_PROXY}/github.com/anchore/ar/@v/v0.1.0.zip
		-> grype-go-github.com%2Fanchore%2Far%2F@v%2Fv0.1.0.zip
	${GRYPE_GO_PROXY}/github.com/anchore/bubbly/@v/v0.2.2.mod
		-> grype-go-github.com%2Fanchore%2Fbubbly%2F@v%2Fv0.2.2.mod
	${GRYPE_GO_PROXY}/github.com/anchore/bubbly/@v/v0.2.2.zip
		-> grype-go-github.com%2Fanchore%2Fbubbly%2F@v%2Fv0.2.2.zip
	${GRYPE_GO_PROXY}/github.com/anchore/clio/@v/v0.1.2.mod
		-> grype-go-github.com%2Fanchore%2Fclio%2F@v%2Fv0.1.2.mod
	${GRYPE_GO_PROXY}/github.com/anchore/clio/@v/v0.1.2.zip
		-> grype-go-github.com%2Fanchore%2Fclio%2F@v%2Fv0.1.2.zip
	${GRYPE_GO_PROXY}/github.com/anchore/fangs/@v/v0.1.1.mod
		-> grype-go-github.com%2Fanchore%2Ffangs%2F@v%2Fv0.1.1.mod
	${GRYPE_GO_PROXY}/github.com/anchore/fangs/@v/v0.1.1.zip
		-> grype-go-github.com%2Fanchore%2Ffangs%2F@v%2Fv0.1.1.zip
	${GRYPE_GO_PROXY}/github.com/anchore/go-collections/@v/v0.1.1.mod
		-> grype-go-github.com%2Fanchore%2Fgo-collections%2F@v%2Fv0.1.1.mod
	${GRYPE_GO_PROXY}/github.com/anchore/go-collections/@v/v0.1.1.zip
		-> grype-go-github.com%2Fanchore%2Fgo-collections%2F@v%2Fv0.1.1.zip
	${GRYPE_GO_PROXY}/github.com/anchore/go-homedir/@v/v0.1.1.mod
		-> grype-go-github.com%2Fanchore%2Fgo-homedir%2F@v%2Fv0.1.1.mod
	${GRYPE_GO_PROXY}/github.com/anchore/go-homedir/@v/v0.1.1.zip
		-> grype-go-github.com%2Fanchore%2Fgo-homedir%2F@v%2Fv0.1.1.zip
	${GRYPE_GO_PROXY}/github.com/anchore/go-logger/@v/v0.2.0.mod
		-> grype-go-github.com%2Fanchore%2Fgo-logger%2F@v%2Fv0.2.0.mod
	${GRYPE_GO_PROXY}/github.com/anchore/go-logger/@v/v0.2.0.zip
		-> grype-go-github.com%2Fanchore%2Fgo-logger%2F@v%2Fv0.2.0.zip
	${GRYPE_GO_PROXY}/github.com/anchore/go-lzo/@v/v0.1.1.mod
		-> grype-go-github.com%2Fanchore%2Fgo-lzo%2F@v%2Fv0.1.1.mod
	${GRYPE_GO_PROXY}/github.com/anchore/go-lzo/@v/v0.1.1.zip
		-> grype-go-github.com%2Fanchore%2Fgo-lzo%2F@v%2Fv0.1.1.zip
	${GRYPE_GO_PROXY}/github.com/anchore/go-macholibre/@v/v0.1.1.mod
		-> grype-go-github.com%2Fanchore%2Fgo-macholibre%2F@v%2Fv0.1.1.mod
	${GRYPE_GO_PROXY}/github.com/anchore/go-macholibre/@v/v0.1.1.zip
		-> grype-go-github.com%2Fanchore%2Fgo-macholibre%2F@v%2Fv0.1.1.zip
	${GRYPE_GO_PROXY}/github.com/anchore/go-rpmdb/@v/v0.2.2.mod
		-> grype-go-github.com%2Fanchore%2Fgo-rpmdb%2F@v%2Fv0.2.2.mod
	${GRYPE_GO_PROXY}/github.com/anchore/go-rpmdb/@v/v0.2.2.zip
		-> grype-go-github.com%2Fanchore%2Fgo-rpmdb%2F@v%2Fv0.2.2.zip
	${GRYPE_GO_PROXY}/github.com/anchore/go-struct-converter/@v/v0.2.0-rc2.mod
		-> grype-go-github.com%2Fanchore%2Fgo-struct-converter%2F@v%2Fv0.2.0-rc2.mod
	${GRYPE_GO_PROXY}/github.com/anchore/go-struct-converter/@v/v0.2.0-rc2.zip
		-> grype-go-github.com%2Fanchore%2Fgo-struct-converter%2F@v%2Fv0.2.0-rc2.zip
	${GRYPE_GO_PROXY}/github.com/anchore/go-sync/@v/v0.1.2.mod
		-> grype-go-github.com%2Fanchore%2Fgo-sync%2F@v%2Fv0.1.2.mod
	${GRYPE_GO_PROXY}/github.com/anchore/go-sync/@v/v0.1.2.zip
		-> grype-go-github.com%2Fanchore%2Fgo-sync%2F@v%2Fv0.1.2.zip
	${GRYPE_GO_PROXY}/github.com/anchore/go-version/@v/v1.2.2-0.20210903204242-51efa5b487c4.mod
		-> grype-go-github.com%2Fanchore%2Fgo-version%2F@v%2Fv1.2.2-0.20210903204242-51efa5b487c4.mod
	${GRYPE_GO_PROXY}/github.com/anchore/go-version/@v/v1.2.2-0.20210903204242-51efa5b487c4.zip
		-> grype-go-github.com%2Fanchore%2Fgo-version%2F@v%2Fv1.2.2-0.20210903204242-51efa5b487c4.zip
	${GRYPE_GO_PROXY}/github.com/anchore/packageurl-go/@v/v0.2.0.mod
		-> grype-go-github.com%2Fanchore%2Fpackageurl-go%2F@v%2Fv0.2.0.mod
	${GRYPE_GO_PROXY}/github.com/anchore/packageurl-go/@v/v0.2.0.zip
		-> grype-go-github.com%2Fanchore%2Fpackageurl-go%2F@v%2Fv0.2.0.zip
	${GRYPE_GO_PROXY}/github.com/anchore/stereoscope/@v/v0.4.3.mod
		-> grype-go-github.com%2Fanchore%2Fstereoscope%2F@v%2Fv0.4.3.mod
	${GRYPE_GO_PROXY}/github.com/anchore/stereoscope/@v/v0.4.3.zip
		-> grype-go-github.com%2Fanchore%2Fstereoscope%2F@v%2Fv0.4.3.zip
	${GRYPE_GO_PROXY}/github.com/anchore/syft/@v/v1.58.0.mod
		-> grype-go-github.com%2Fanchore%2Fsyft%2F@v%2Fv1.58.0.mod
	${GRYPE_GO_PROXY}/github.com/anchore/syft/@v/v1.58.0.zip
		-> grype-go-github.com%2Fanchore%2Fsyft%2F@v%2Fv1.58.0.zip
	${GRYPE_GO_PROXY}/github.com/andybalholm/brotli/@v/v1.2.8.mod
		-> grype-go-github.com%2Fandybalholm%2Fbrotli%2F@v%2Fv1.2.8.mod
	${GRYPE_GO_PROXY}/github.com/andybalholm/brotli/@v/v1.2.8.zip
		-> grype-go-github.com%2Fandybalholm%2Fbrotli%2F@v%2Fv1.2.8.zip
	${GRYPE_GO_PROXY}/github.com/apparentlymart/go-textseg/v15/@v/v15.0.0.mod
		-> grype-go-github.com%2Fapparentlymart%2Fgo-textseg%2Fv15%2F@v%2Fv15.0.0.mod
	${GRYPE_GO_PROXY}/github.com/apparentlymart/go-textseg/v15/@v/v15.0.0.zip
		-> grype-go-github.com%2Fapparentlymart%2Fgo-textseg%2Fv15%2F@v%2Fv15.0.0.zip
	${GRYPE_GO_PROXY}/github.com/apparentlymart/go-textseg/v17/@v/v17.0.1.mod
		-> grype-go-github.com%2Fapparentlymart%2Fgo-textseg%2Fv17%2F@v%2Fv17.0.1.mod
	${GRYPE_GO_PROXY}/github.com/apparentlymart/go-textseg/v17/@v/v17.0.1.zip
		-> grype-go-github.com%2Fapparentlymart%2Fgo-textseg%2Fv17%2F@v%2Fv17.0.1.zip
	${GRYPE_GO_PROXY}/github.com/aquasecurity/go-pep440-version/@v/v0.0.1.mod
		-> grype-go-github.com%2Faquasecurity%2Fgo-pep440-version%2F@v%2Fv0.0.1.mod
	${GRYPE_GO_PROXY}/github.com/aquasecurity/go-pep440-version/@v/v0.0.1.zip
		-> grype-go-github.com%2Faquasecurity%2Fgo-pep440-version%2F@v%2Fv0.0.1.zip
	${GRYPE_GO_PROXY}/github.com/aquasecurity/go-version/@v/v0.0.1.mod
		-> grype-go-github.com%2Faquasecurity%2Fgo-version%2F@v%2Fv0.0.1.mod
	${GRYPE_GO_PROXY}/github.com/aquasecurity/go-version/@v/v0.0.1.zip
		-> grype-go-github.com%2Faquasecurity%2Fgo-version%2F@v%2Fv0.0.1.zip
	${GRYPE_GO_PROXY}/github.com/araddon/dateparse/@v/v0.0.0-20210429162001-6b43995a97de.mod
		-> grype-go-github.com%2Faraddon%2Fdateparse%2F@v%2Fv0.0.0-20210429162001-6b43995a97de.mod
	${GRYPE_GO_PROXY}/github.com/araddon/dateparse/@v/v0.0.0-20210429162001-6b43995a97de.zip
		-> grype-go-github.com%2Faraddon%2Fdateparse%2F@v%2Fv0.0.0-20210429162001-6b43995a97de.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/@v/v1.48.0.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2F@v%2Fv1.48.0.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/@v/v1.48.0.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2F@v%2Fv1.48.0.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/aws/protocol/eventstream/@v/v1.7.20.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Faws%2Fprotocol%2Feventstream%2F@v%2Fv1.7.20.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/aws/protocol/eventstream/@v/v1.7.20.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Faws%2Fprotocol%2Feventstream%2F@v%2Fv1.7.20.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/config/@v/v1.33.18.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fconfig%2F@v%2Fv1.33.18.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/config/@v/v1.33.18.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fconfig%2F@v%2Fv1.33.18.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/credentials/@v/v1.21.0.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fcredentials%2F@v%2Fv1.21.0.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/credentials/@v/v1.21.0.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fcredentials%2F@v%2Fv1.21.0.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/feature/ec2/imds/@v/v1.20.9.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Ffeature%2Fec2%2Fimds%2F@v%2Fv1.20.9.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/feature/ec2/imds/@v/v1.20.9.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Ffeature%2Fec2%2Fimds%2F@v%2Fv1.20.9.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/internal/configsources/@v/v1.5.12.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Finternal%2Fconfigsources%2F@v%2Fv1.5.12.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/internal/configsources/@v/v1.5.12.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Finternal%2Fconfigsources%2F@v%2Fv1.5.12.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/internal/endpoints/v2/@v/v2.8.12.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Finternal%2Fendpoints%2Fv2%2F@v%2Fv2.8.12.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/internal/endpoints/v2/@v/v2.8.12.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Finternal%2Fendpoints%2Fv2%2F@v%2Fv2.8.12.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/internal/v4a/@v/v1.5.12.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Finternal%2Fv4a%2F@v%2Fv1.5.12.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/internal/v4a/@v/v1.5.12.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Finternal%2Fv4a%2F@v%2Fv1.5.12.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/internal/accept-encoding/@v/v1.13.25.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Finternal%2Faccept-encoding%2F@v%2Fv1.13.25.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/internal/accept-encoding/@v/v1.13.25.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Finternal%2Faccept-encoding%2F@v%2Fv1.13.25.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/internal/checksum/@v/v1.11.5.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Finternal%2Fchecksum%2F@v%2Fv1.11.5.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/internal/checksum/@v/v1.11.5.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Finternal%2Fchecksum%2F@v%2Fv1.11.5.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/internal/presigned-url/@v/v1.14.12.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Finternal%2Fpresigned-url%2F@v%2Fv1.14.12.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/internal/presigned-url/@v/v1.14.12.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Finternal%2Fpresigned-url%2F@v%2Fv1.14.12.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/internal/s3shared/@v/v1.20.4.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Finternal%2Fs3shared%2F@v%2Fv1.20.4.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/internal/s3shared/@v/v1.20.4.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Finternal%2Fs3shared%2F@v%2Fv1.20.4.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/s3/@v/v1.114.0.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Fs3%2F@v%2Fv1.114.0.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/s3/@v/v1.114.0.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Fs3%2F@v%2Fv1.114.0.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/signin/@v/v1.13.1.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Fsignin%2F@v%2Fv1.13.1.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/signin/@v/v1.13.1.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Fsignin%2F@v%2Fv1.13.1.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/sso/@v/v1.39.5.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Fsso%2F@v%2Fv1.39.5.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/sso/@v/v1.39.5.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Fsso%2F@v%2Fv1.39.5.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/ssooidc/@v/v1.44.5.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Fssooidc%2F@v%2Fv1.44.5.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/ssooidc/@v/v1.44.5.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Fssooidc%2F@v%2Fv1.44.5.zip
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/sts/@v/v1.52.0.mod
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Fsts%2F@v%2Fv1.52.0.mod
	${GRYPE_GO_PROXY}/github.com/aws/aws-sdk-go-v2/service/sts/@v/v1.52.0.zip
		-> grype-go-github.com%2Faws%2Faws-sdk-go-v2%2Fservice%2Fsts%2F@v%2Fv1.52.0.zip
	${GRYPE_GO_PROXY}/github.com/aws/smithy-go/@v/v1.28.9.mod
		-> grype-go-github.com%2Faws%2Fsmithy-go%2F@v%2Fv1.28.9.mod
	${GRYPE_GO_PROXY}/github.com/aws/smithy-go/@v/v1.28.9.zip
		-> grype-go-github.com%2Faws%2Fsmithy-go%2F@v%2Fv1.28.9.zip
	${GRYPE_GO_PROXY}/github.com/aymanbagabas/go-osc52/v2/@v/v2.0.1.mod
		-> grype-go-github.com%2Faymanbagabas%2Fgo-osc52%2Fv2%2F@v%2Fv2.0.1.mod
	${GRYPE_GO_PROXY}/github.com/aymanbagabas/go-osc52/v2/@v/v2.0.1.zip
		-> grype-go-github.com%2Faymanbagabas%2Fgo-osc52%2Fv2%2F@v%2Fv2.0.1.zip
	${GRYPE_GO_PROXY}/github.com/bahlo/generic-list-go/@v/v0.2.0.mod
		-> grype-go-github.com%2Fbahlo%2Fgeneric-list-go%2F@v%2Fv0.2.0.mod
	${GRYPE_GO_PROXY}/github.com/bahlo/generic-list-go/@v/v0.2.0.zip
		-> grype-go-github.com%2Fbahlo%2Fgeneric-list-go%2F@v%2Fv0.2.0.zip
	${GRYPE_GO_PROXY}/github.com/bgentry/go-netrc/@v/v0.0.0-20140422174119-9fd32a8b3d3d.mod
		-> grype-go-github.com%2Fbgentry%2Fgo-netrc%2F@v%2Fv0.0.0-20140422174119-9fd32a8b3d3d.mod
	${GRYPE_GO_PROXY}/github.com/bgentry/go-netrc/@v/v0.0.0-20140422174119-9fd32a8b3d3d.zip
		-> grype-go-github.com%2Fbgentry%2Fgo-netrc%2F@v%2Fv0.0.0-20140422174119-9fd32a8b3d3d.zip
	${GRYPE_GO_PROXY}/github.com/bitnami/go-version/@v/v0.0.0-20250505154626-452e8c5ee607.mod
		-> grype-go-github.com%2Fbitnami%2Fgo-version%2F@v%2Fv0.0.0-20250505154626-452e8c5ee607.mod
	${GRYPE_GO_PROXY}/github.com/bitnami/go-version/@v/v0.0.0-20250505154626-452e8c5ee607.zip
		-> grype-go-github.com%2Fbitnami%2Fgo-version%2F@v%2Fv0.0.0-20250505154626-452e8c5ee607.zip
	${GRYPE_GO_PROXY}/github.com/bmatcuk/doublestar/v2/@v/v2.0.4.mod
		-> grype-go-github.com%2Fbmatcuk%2Fdoublestar%2Fv2%2F@v%2Fv2.0.4.mod
	${GRYPE_GO_PROXY}/github.com/bmatcuk/doublestar/v2/@v/v2.0.4.zip
		-> grype-go-github.com%2Fbmatcuk%2Fdoublestar%2Fv2%2F@v%2Fv2.0.4.zip
	${GRYPE_GO_PROXY}/github.com/bmatcuk/doublestar/v4/@v/v4.10.7.mod
		-> grype-go-github.com%2Fbmatcuk%2Fdoublestar%2Fv4%2F@v%2Fv4.10.7.mod
	${GRYPE_GO_PROXY}/github.com/bmatcuk/doublestar/v4/@v/v4.10.7.zip
		-> grype-go-github.com%2Fbmatcuk%2Fdoublestar%2Fv4%2F@v%2Fv4.10.7.zip
	${GRYPE_GO_PROXY}/github.com/bodgit/plumbing/@v/v1.3.0.mod
		-> grype-go-github.com%2Fbodgit%2Fplumbing%2F@v%2Fv1.3.0.mod
	${GRYPE_GO_PROXY}/github.com/bodgit/plumbing/@v/v1.3.0.zip
		-> grype-go-github.com%2Fbodgit%2Fplumbing%2F@v%2Fv1.3.0.zip
	${GRYPE_GO_PROXY}/github.com/bodgit/sevenzip/@v/v1.6.1.mod
		-> grype-go-github.com%2Fbodgit%2Fsevenzip%2F@v%2Fv1.6.1.mod
	${GRYPE_GO_PROXY}/github.com/bodgit/sevenzip/@v/v1.6.1.zip
		-> grype-go-github.com%2Fbodgit%2Fsevenzip%2F@v%2Fv1.6.1.zip
	${GRYPE_GO_PROXY}/github.com/bodgit/windows/@v/v1.0.1.mod
		-> grype-go-github.com%2Fbodgit%2Fwindows%2F@v%2Fv1.0.1.mod
	${GRYPE_GO_PROXY}/github.com/bodgit/windows/@v/v1.0.1.zip
		-> grype-go-github.com%2Fbodgit%2Fwindows%2F@v%2Fv1.0.1.zip
	${GRYPE_GO_PROXY}/github.com/buger/jsonparser/@v/v1.1.2.mod
		-> grype-go-github.com%2Fbuger%2Fjsonparser%2F@v%2Fv1.1.2.mod
	${GRYPE_GO_PROXY}/github.com/buger/jsonparser/@v/v1.1.2.zip
		-> grype-go-github.com%2Fbuger%2Fjsonparser%2F@v%2Fv1.1.2.zip
	${GRYPE_GO_PROXY}/github.com/cespare/xxhash/v2/@v/v2.3.0.mod
		-> grype-go-github.com%2Fcespare%2Fxxhash%2Fv2%2F@v%2Fv2.3.0.mod
	${GRYPE_GO_PROXY}/github.com/cespare/xxhash/v2/@v/v2.3.0.zip
		-> grype-go-github.com%2Fcespare%2Fxxhash%2Fv2%2F@v%2Fv2.3.0.zip
	${GRYPE_GO_PROXY}/github.com/charmbracelet/bubbles/@v/v1.0.1.mod
		-> grype-go-github.com%2Fcharmbracelet%2Fbubbles%2F@v%2Fv1.0.1.mod
	${GRYPE_GO_PROXY}/github.com/charmbracelet/bubbles/@v/v1.0.1.zip
		-> grype-go-github.com%2Fcharmbracelet%2Fbubbles%2F@v%2Fv1.0.1.zip
	${GRYPE_GO_PROXY}/github.com/charmbracelet/bubbletea/@v/v1.3.11.mod
		-> grype-go-github.com%2Fcharmbracelet%2Fbubbletea%2F@v%2Fv1.3.11.mod
	${GRYPE_GO_PROXY}/github.com/charmbracelet/bubbletea/@v/v1.3.11.zip
		-> grype-go-github.com%2Fcharmbracelet%2Fbubbletea%2F@v%2Fv1.3.11.zip
	${GRYPE_GO_PROXY}/github.com/charmbracelet/colorprofile/@v/v0.4.3.mod
		-> grype-go-github.com%2Fcharmbracelet%2Fcolorprofile%2F@v%2Fv0.4.3.mod
	${GRYPE_GO_PROXY}/github.com/charmbracelet/colorprofile/@v/v0.4.3.zip
		-> grype-go-github.com%2Fcharmbracelet%2Fcolorprofile%2F@v%2Fv0.4.3.zip
	${GRYPE_GO_PROXY}/github.com/charmbracelet/harmonica/@v/v0.2.0.mod
		-> grype-go-github.com%2Fcharmbracelet%2Fharmonica%2F@v%2Fv0.2.0.mod
	${GRYPE_GO_PROXY}/github.com/charmbracelet/harmonica/@v/v0.2.0.zip
		-> grype-go-github.com%2Fcharmbracelet%2Fharmonica%2F@v%2Fv0.2.0.zip
	${GRYPE_GO_PROXY}/github.com/charmbracelet/lipgloss/@v/v1.1.1.mod
		-> grype-go-github.com%2Fcharmbracelet%2Flipgloss%2F@v%2Fv1.1.1.mod
	${GRYPE_GO_PROXY}/github.com/charmbracelet/lipgloss/@v/v1.1.1.zip
		-> grype-go-github.com%2Fcharmbracelet%2Flipgloss%2F@v%2Fv1.1.1.zip
	${GRYPE_GO_PROXY}/github.com/charmbracelet/x/ansi/@v/v0.11.6.mod
		-> grype-go-github.com%2Fcharmbracelet%2Fx%2Fansi%2F@v%2Fv0.11.6.mod
	${GRYPE_GO_PROXY}/github.com/charmbracelet/x/ansi/@v/v0.11.6.zip
		-> grype-go-github.com%2Fcharmbracelet%2Fx%2Fansi%2F@v%2Fv0.11.6.zip
	${GRYPE_GO_PROXY}/github.com/charmbracelet/x/cellbuf/@v/v0.0.15.mod
		-> grype-go-github.com%2Fcharmbracelet%2Fx%2Fcellbuf%2F@v%2Fv0.0.15.mod
	${GRYPE_GO_PROXY}/github.com/charmbracelet/x/cellbuf/@v/v0.0.15.zip
		-> grype-go-github.com%2Fcharmbracelet%2Fx%2Fcellbuf%2F@v%2Fv0.0.15.zip
	${GRYPE_GO_PROXY}/github.com/charmbracelet/x/term/@v/v0.2.2.mod
		-> grype-go-github.com%2Fcharmbracelet%2Fx%2Fterm%2F@v%2Fv0.2.2.mod
	${GRYPE_GO_PROXY}/github.com/charmbracelet/x/term/@v/v0.2.2.zip
		-> grype-go-github.com%2Fcharmbracelet%2Fx%2Fterm%2F@v%2Fv0.2.2.zip
	${GRYPE_GO_PROXY}/github.com/clipperhouse/displaywidth/@v/v0.11.0.mod
		-> grype-go-github.com%2Fclipperhouse%2Fdisplaywidth%2F@v%2Fv0.11.0.mod
	${GRYPE_GO_PROXY}/github.com/clipperhouse/displaywidth/@v/v0.11.0.zip
		-> grype-go-github.com%2Fclipperhouse%2Fdisplaywidth%2F@v%2Fv0.11.0.zip
	${GRYPE_GO_PROXY}/github.com/clipperhouse/uax29/v2/@v/v2.7.0.mod
		-> grype-go-github.com%2Fclipperhouse%2Fuax29%2Fv2%2F@v%2Fv2.7.0.mod
	${GRYPE_GO_PROXY}/github.com/clipperhouse/uax29/v2/@v/v2.7.0.zip
		-> grype-go-github.com%2Fclipperhouse%2Fuax29%2Fv2%2F@v%2Fv2.7.0.zip
	${GRYPE_GO_PROXY}/github.com/cloudflare/circl/@v/v1.6.5.mod
		-> grype-go-github.com%2Fcloudflare%2Fcircl%2F@v%2Fv1.6.5.mod
	${GRYPE_GO_PROXY}/github.com/cloudflare/circl/@v/v1.6.5.zip
		-> grype-go-github.com%2Fcloudflare%2Fcircl%2F@v%2Fv1.6.5.zip
	${GRYPE_GO_PROXY}/github.com/cncf/xds/go/@v/v0.0.0-20260202195803-dba9d589def2.mod
		-> grype-go-github.com%2Fcncf%2Fxds%2Fgo%2F@v%2Fv0.0.0-20260202195803-dba9d589def2.mod
	${GRYPE_GO_PROXY}/github.com/cncf/xds/go/@v/v0.0.0-20260202195803-dba9d589def2.zip
		-> grype-go-github.com%2Fcncf%2Fxds%2Fgo%2F@v%2Fv0.0.0-20260202195803-dba9d589def2.zip
	${GRYPE_GO_PROXY}/github.com/containerd/cgroups/v3/@v/v3.1.3.mod
		-> grype-go-github.com%2Fcontainerd%2Fcgroups%2Fv3%2F@v%2Fv3.1.3.mod
	${GRYPE_GO_PROXY}/github.com/containerd/cgroups/v3/@v/v3.1.3.zip
		-> grype-go-github.com%2Fcontainerd%2Fcgroups%2Fv3%2F@v%2Fv3.1.3.zip
	${GRYPE_GO_PROXY}/github.com/containerd/containerd/api/@v/v1.12.0.mod
		-> grype-go-github.com%2Fcontainerd%2Fcontainerd%2Fapi%2F@v%2Fv1.12.0.mod
	${GRYPE_GO_PROXY}/github.com/containerd/containerd/api/@v/v1.12.0.zip
		-> grype-go-github.com%2Fcontainerd%2Fcontainerd%2Fapi%2F@v%2Fv1.12.0.zip
	${GRYPE_GO_PROXY}/github.com/containerd/containerd/v2/@v/v2.4.3.mod
		-> grype-go-github.com%2Fcontainerd%2Fcontainerd%2Fv2%2F@v%2Fv2.4.3.mod
	${GRYPE_GO_PROXY}/github.com/containerd/containerd/v2/@v/v2.4.3.zip
		-> grype-go-github.com%2Fcontainerd%2Fcontainerd%2Fv2%2F@v%2Fv2.4.3.zip
	${GRYPE_GO_PROXY}/github.com/containerd/continuity/@v/v0.5.0.mod
		-> grype-go-github.com%2Fcontainerd%2Fcontinuity%2F@v%2Fv0.5.0.mod
	${GRYPE_GO_PROXY}/github.com/containerd/continuity/@v/v0.5.0.zip
		-> grype-go-github.com%2Fcontainerd%2Fcontinuity%2F@v%2Fv0.5.0.zip
	${GRYPE_GO_PROXY}/github.com/containerd/errdefs/@v/v1.0.0.mod
		-> grype-go-github.com%2Fcontainerd%2Ferrdefs%2F@v%2Fv1.0.0.mod
	${GRYPE_GO_PROXY}/github.com/containerd/errdefs/@v/v1.0.0.zip
		-> grype-go-github.com%2Fcontainerd%2Ferrdefs%2F@v%2Fv1.0.0.zip
	${GRYPE_GO_PROXY}/github.com/containerd/errdefs/pkg/@v/v0.3.0.mod
		-> grype-go-github.com%2Fcontainerd%2Ferrdefs%2Fpkg%2F@v%2Fv0.3.0.mod
	${GRYPE_GO_PROXY}/github.com/containerd/errdefs/pkg/@v/v0.3.0.zip
		-> grype-go-github.com%2Fcontainerd%2Ferrdefs%2Fpkg%2F@v%2Fv0.3.0.zip
	${GRYPE_GO_PROXY}/github.com/containerd/fifo/@v/v1.1.0.mod
		-> grype-go-github.com%2Fcontainerd%2Ffifo%2F@v%2Fv1.1.0.mod
	${GRYPE_GO_PROXY}/github.com/containerd/fifo/@v/v1.1.0.zip
		-> grype-go-github.com%2Fcontainerd%2Ffifo%2F@v%2Fv1.1.0.zip
	${GRYPE_GO_PROXY}/github.com/containerd/log/@v/v0.2.0.mod
		-> grype-go-github.com%2Fcontainerd%2Flog%2F@v%2Fv0.2.0.mod
	${GRYPE_GO_PROXY}/github.com/containerd/log/@v/v0.2.0.zip
		-> grype-go-github.com%2Fcontainerd%2Flog%2F@v%2Fv0.2.0.zip
	${GRYPE_GO_PROXY}/github.com/containerd/log/otel/@v/v0.1.0.mod
		-> grype-go-github.com%2Fcontainerd%2Flog%2Fotel%2F@v%2Fv0.1.0.mod
	${GRYPE_GO_PROXY}/github.com/containerd/log/otel/@v/v0.1.0.zip
		-> grype-go-github.com%2Fcontainerd%2Flog%2Fotel%2F@v%2Fv0.1.0.zip
	${GRYPE_GO_PROXY}/github.com/containerd/platforms/@v/v1.0.0-rc.5.mod
		-> grype-go-github.com%2Fcontainerd%2Fplatforms%2F@v%2Fv1.0.0-rc.5.mod
	${GRYPE_GO_PROXY}/github.com/containerd/platforms/@v/v1.0.0-rc.5.zip
		-> grype-go-github.com%2Fcontainerd%2Fplatforms%2F@v%2Fv1.0.0-rc.5.zip
	${GRYPE_GO_PROXY}/github.com/containerd/plugin/@v/v1.1.0.mod
		-> grype-go-github.com%2Fcontainerd%2Fplugin%2F@v%2Fv1.1.0.mod
	${GRYPE_GO_PROXY}/github.com/containerd/plugin/@v/v1.1.0.zip
		-> grype-go-github.com%2Fcontainerd%2Fplugin%2F@v%2Fv1.1.0.zip
	${GRYPE_GO_PROXY}/github.com/containerd/stargz-snapshotter/estargz/@v/v0.19.0.mod
		-> grype-go-github.com%2Fcontainerd%2Fstargz-snapshotter%2Festargz%2F@v%2Fv0.19.0.mod
	${GRYPE_GO_PROXY}/github.com/containerd/stargz-snapshotter/estargz/@v/v0.19.0.zip
		-> grype-go-github.com%2Fcontainerd%2Fstargz-snapshotter%2Festargz%2F@v%2Fv0.19.0.zip
	${GRYPE_GO_PROXY}/github.com/containerd/ttrpc/@v/v1.2.9.mod
		-> grype-go-github.com%2Fcontainerd%2Fttrpc%2F@v%2Fv1.2.9.mod
	${GRYPE_GO_PROXY}/github.com/containerd/ttrpc/@v/v1.2.9.zip
		-> grype-go-github.com%2Fcontainerd%2Fttrpc%2F@v%2Fv1.2.9.zip
	${GRYPE_GO_PROXY}/github.com/containerd/typeurl/v2/@v/v2.3.0.mod
		-> grype-go-github.com%2Fcontainerd%2Ftypeurl%2Fv2%2F@v%2Fv2.3.0.mod
	${GRYPE_GO_PROXY}/github.com/containerd/typeurl/v2/@v/v2.3.0.zip
		-> grype-go-github.com%2Fcontainerd%2Ftypeurl%2Fv2%2F@v%2Fv2.3.0.zip
	${GRYPE_GO_PROXY}/github.com/containers/libtrust/@v/v0.0.0-20230121012942-c1716e8a8d01.mod
		-> grype-go-github.com%2Fcontainers%2Flibtrust%2F@v%2Fv0.0.0-20230121012942-c1716e8a8d01.mod
	${GRYPE_GO_PROXY}/github.com/containers/libtrust/@v/v0.0.0-20230121012942-c1716e8a8d01.zip
		-> grype-go-github.com%2Fcontainers%2Flibtrust%2F@v%2Fv0.0.0-20230121012942-c1716e8a8d01.zip
	${GRYPE_GO_PROXY}/github.com/containers/ocicrypt/@v/v1.3.2.mod
		-> grype-go-github.com%2Fcontainers%2Focicrypt%2F@v%2Fv1.3.2.mod
	${GRYPE_GO_PROXY}/github.com/containers/ocicrypt/@v/v1.3.2.zip
		-> grype-go-github.com%2Fcontainers%2Focicrypt%2F@v%2Fv1.3.2.zip
	${GRYPE_GO_PROXY}/github.com/cyberphone/json-canonicalization/@v/v0.0.0-20241213102144-19d51d7fe467.mod
		-> grype-go-github.com%2Fcyberphone%2Fjson-canonicalization%2F@v%2Fv0.0.0-20241213102144-19d51d7fe467.mod
	${GRYPE_GO_PROXY}/github.com/cyberphone/json-canonicalization/@v/v0.0.0-20241213102144-19d51d7fe467.zip
		-> grype-go-github.com%2Fcyberphone%2Fjson-canonicalization%2F@v%2Fv0.0.0-20241213102144-19d51d7fe467.zip
	${GRYPE_GO_PROXY}/github.com/cyphar/filepath-securejoin/@v/v0.7.0.mod
		-> grype-go-github.com%2Fcyphar%2Ffilepath-securejoin%2F@v%2Fv0.7.0.mod
	${GRYPE_GO_PROXY}/github.com/cyphar/filepath-securejoin/@v/v0.7.0.zip
		-> grype-go-github.com%2Fcyphar%2Ffilepath-securejoin%2F@v%2Fv0.7.0.zip
	${GRYPE_GO_PROXY}/github.com/dave/jennifer/@v/v1.7.1.mod
		-> grype-go-github.com%2Fdave%2Fjennifer%2F@v%2Fv1.7.1.mod
	${GRYPE_GO_PROXY}/github.com/dave/jennifer/@v/v1.7.1.zip
		-> grype-go-github.com%2Fdave%2Fjennifer%2F@v%2Fv1.7.1.zip
	${GRYPE_GO_PROXY}/github.com/deitch/magic/@v/v1.0.0.mod
		-> grype-go-github.com%2Fdeitch%2Fmagic%2F@v%2Fv1.0.0.mod
	${GRYPE_GO_PROXY}/github.com/deitch/magic/@v/v1.0.0.zip
		-> grype-go-github.com%2Fdeitch%2Fmagic%2F@v%2Fv1.0.0.zip
	${GRYPE_GO_PROXY}/github.com/diskfs/go-diskfs/@v/v1.9.4.mod
		-> grype-go-github.com%2Fdiskfs%2Fgo-diskfs%2F@v%2Fv1.9.4.mod
	${GRYPE_GO_PROXY}/github.com/diskfs/go-diskfs/@v/v1.9.4.zip
		-> grype-go-github.com%2Fdiskfs%2Fgo-diskfs%2F@v%2Fv1.9.4.zip
	${GRYPE_GO_PROXY}/github.com/distribution/reference/@v/v0.6.0.mod
		-> grype-go-github.com%2Fdistribution%2Freference%2F@v%2Fv0.6.0.mod
	${GRYPE_GO_PROXY}/github.com/distribution/reference/@v/v0.6.0.zip
		-> grype-go-github.com%2Fdistribution%2Freference%2F@v%2Fv0.6.0.zip
	${GRYPE_GO_PROXY}/github.com/docker/cli/@v/v29.10.1+incompatible.mod
		-> grype-go-github.com%2Fdocker%2Fcli%2F@v%2Fv29.10.1+incompatible.mod
	${GRYPE_GO_PROXY}/github.com/docker/cli/@v/v29.10.1+incompatible.zip
		-> grype-go-github.com%2Fdocker%2Fcli%2F@v%2Fv29.10.1+incompatible.zip
	${GRYPE_GO_PROXY}/github.com/docker/docker-credential-helpers/@v/v0.9.13.mod
		-> grype-go-github.com%2Fdocker%2Fdocker-credential-helpers%2F@v%2Fv0.9.13.mod
	${GRYPE_GO_PROXY}/github.com/docker/docker-credential-helpers/@v/v0.9.13.zip
		-> grype-go-github.com%2Fdocker%2Fdocker-credential-helpers%2F@v%2Fv0.9.13.zip
	${GRYPE_GO_PROXY}/github.com/docker/go-connections/@v/v0.8.2.mod
		-> grype-go-github.com%2Fdocker%2Fgo-connections%2F@v%2Fv0.8.2.mod
	${GRYPE_GO_PROXY}/github.com/docker/go-connections/@v/v0.8.2.zip
		-> grype-go-github.com%2Fdocker%2Fgo-connections%2F@v%2Fv0.8.2.zip
	${GRYPE_GO_PROXY}/github.com/docker/go-units/@v/v0.5.0.mod
		-> grype-go-github.com%2Fdocker%2Fgo-units%2F@v%2Fv0.5.0.mod
	${GRYPE_GO_PROXY}/github.com/docker/go-units/@v/v0.5.0.zip
		-> grype-go-github.com%2Fdocker%2Fgo-units%2F@v%2Fv0.5.0.zip
	${GRYPE_GO_PROXY}/github.com/dsnet/compress/@v/v0.0.2-0.20230904184137-39efe44ab707.mod
		-> grype-go-github.com%2Fdsnet%2Fcompress%2F@v%2Fv0.0.2-0.20230904184137-39efe44ab707.mod
	${GRYPE_GO_PROXY}/github.com/dsnet/compress/@v/v0.0.2-0.20230904184137-39efe44ab707.zip
		-> grype-go-github.com%2Fdsnet%2Fcompress%2F@v%2Fv0.0.2-0.20230904184137-39efe44ab707.zip
	${GRYPE_GO_PROXY}/github.com/dustin/go-humanize/@v/v1.1.0.mod
		-> grype-go-github.com%2Fdustin%2Fgo-humanize%2F@v%2Fv1.1.0.mod
	${GRYPE_GO_PROXY}/github.com/dustin/go-humanize/@v/v1.1.0.zip
		-> grype-go-github.com%2Fdustin%2Fgo-humanize%2F@v%2Fv1.1.0.zip
	${GRYPE_GO_PROXY}/github.com/elliotchance/phpserialize/@v/v1.4.0.mod
		-> grype-go-github.com%2Felliotchance%2Fphpserialize%2F@v%2Fv1.4.0.mod
	${GRYPE_GO_PROXY}/github.com/elliotchance/phpserialize/@v/v1.4.0.zip
		-> grype-go-github.com%2Felliotchance%2Fphpserialize%2F@v%2Fv1.4.0.zip
	${GRYPE_GO_PROXY}/github.com/emirpasic/gods/@v/v1.18.1.mod
		-> grype-go-github.com%2Femirpasic%2Fgods%2F@v%2Fv1.18.1.mod
	${GRYPE_GO_PROXY}/github.com/emirpasic/gods/@v/v1.18.1.zip
		-> grype-go-github.com%2Femirpasic%2Fgods%2F@v%2Fv1.18.1.zip
	${GRYPE_GO_PROXY}/github.com/envoyproxy/go-control-plane/envoy/@v/v1.39.1-0.20260819172001-e6e3fd93e4be.mod
		-> grype-go-github.com%2Fenvoyproxy%2Fgo-control-plane%2Fenvoy%2F@v%2Fv1.39.1-0.20260819172001-e6e3fd93e4be.mod
	${GRYPE_GO_PROXY}/github.com/envoyproxy/go-control-plane/envoy/@v/v1.39.1-0.20260819172001-e6e3fd93e4be.zip
		-> grype-go-github.com%2Fenvoyproxy%2Fgo-control-plane%2Fenvoy%2F@v%2Fv1.39.1-0.20260819172001-e6e3fd93e4be.zip
	${GRYPE_GO_PROXY}/github.com/envoyproxy/protoc-gen-validate/@v/v1.3.3.mod
		-> grype-go-github.com%2Fenvoyproxy%2Fprotoc-gen-validate%2F@v%2Fv1.3.3.mod
	${GRYPE_GO_PROXY}/github.com/envoyproxy/protoc-gen-validate/@v/v1.3.3.zip
		-> grype-go-github.com%2Fenvoyproxy%2Fprotoc-gen-validate%2F@v%2Fv1.3.3.zip
	${GRYPE_GO_PROXY}/github.com/erikgeiser/coninput/@v/v0.0.0-20211004153227-1c3628e74d0f.mod
		-> grype-go-github.com%2Ferikgeiser%2Fconinput%2F@v%2Fv0.0.0-20211004153227-1c3628e74d0f.mod
	${GRYPE_GO_PROXY}/github.com/erikgeiser/coninput/@v/v0.0.0-20211004153227-1c3628e74d0f.zip
		-> grype-go-github.com%2Ferikgeiser%2Fconinput%2F@v%2Fv0.0.0-20211004153227-1c3628e74d0f.zip
	${GRYPE_GO_PROXY}/github.com/facebookincubator/nvdtools/@v/v0.1.5.mod
		-> grype-go-github.com%2Ffacebookincubator%2Fnvdtools%2F@v%2Fv0.1.5.mod
	${GRYPE_GO_PROXY}/github.com/facebookincubator/nvdtools/@v/v0.1.5.zip
		-> grype-go-github.com%2Ffacebookincubator%2Fnvdtools%2F@v%2Fv0.1.5.zip
	${GRYPE_GO_PROXY}/github.com/fatih/color/@v/v1.19.0.mod
		-> grype-go-github.com%2Ffatih%2Fcolor%2F@v%2Fv1.19.0.mod
	${GRYPE_GO_PROXY}/github.com/fatih/color/@v/v1.19.0.zip
		-> grype-go-github.com%2Ffatih%2Fcolor%2F@v%2Fv1.19.0.zip
	${GRYPE_GO_PROXY}/github.com/felixge/fgprof/@v/v0.9.5.mod
		-> grype-go-github.com%2Ffelixge%2Ffgprof%2F@v%2Fv0.9.5.mod
	${GRYPE_GO_PROXY}/github.com/felixge/fgprof/@v/v0.9.5.zip
		-> grype-go-github.com%2Ffelixge%2Ffgprof%2F@v%2Fv0.9.5.zip
	${GRYPE_GO_PROXY}/github.com/felixge/httpsnoop/@v/v1.1.0.mod
		-> grype-go-github.com%2Ffelixge%2Fhttpsnoop%2F@v%2Fv1.1.0.mod
	${GRYPE_GO_PROXY}/github.com/felixge/httpsnoop/@v/v1.1.0.zip
		-> grype-go-github.com%2Ffelixge%2Fhttpsnoop%2F@v%2Fv1.1.0.zip
	${GRYPE_GO_PROXY}/github.com/fsnotify/fsnotify/@v/v1.10.1.mod
		-> grype-go-github.com%2Ffsnotify%2Ffsnotify%2F@v%2Fv1.10.1.mod
	${GRYPE_GO_PROXY}/github.com/fsnotify/fsnotify/@v/v1.10.1.zip
		-> grype-go-github.com%2Ffsnotify%2Ffsnotify%2F@v%2Fv1.10.1.zip
	${GRYPE_GO_PROXY}/github.com/gabriel-vasile/mimetype/@v/v1.4.16.mod
		-> grype-go-github.com%2Fgabriel-vasile%2Fmimetype%2F@v%2Fv1.4.16.mod
	${GRYPE_GO_PROXY}/github.com/gabriel-vasile/mimetype/@v/v1.4.16.zip
		-> grype-go-github.com%2Fgabriel-vasile%2Fmimetype%2F@v%2Fv1.4.16.zip
	${GRYPE_GO_PROXY}/github.com/github/go-spdx/v2/@v/v2.8.0.mod
		-> grype-go-github.com%2Fgithub%2Fgo-spdx%2Fv2%2F@v%2Fv2.8.0.mod
	${GRYPE_GO_PROXY}/github.com/github/go-spdx/v2/@v/v2.8.0.zip
		-> grype-go-github.com%2Fgithub%2Fgo-spdx%2Fv2%2F@v%2Fv2.8.0.zip
	${GRYPE_GO_PROXY}/github.com/gkampitakis/ciinfo/@v/v0.3.4.mod
		-> grype-go-github.com%2Fgkampitakis%2Fciinfo%2F@v%2Fv0.3.4.mod
	${GRYPE_GO_PROXY}/github.com/gkampitakis/ciinfo/@v/v0.3.4.zip
		-> grype-go-github.com%2Fgkampitakis%2Fciinfo%2F@v%2Fv0.3.4.zip
	${GRYPE_GO_PROXY}/github.com/gkampitakis/go-snaps/@v/v0.5.26.mod
		-> grype-go-github.com%2Fgkampitakis%2Fgo-snaps%2F@v%2Fv0.5.26.mod
	${GRYPE_GO_PROXY}/github.com/gkampitakis/go-snaps/@v/v0.5.26.zip
		-> grype-go-github.com%2Fgkampitakis%2Fgo-snaps%2F@v%2Fv0.5.26.zip
	${GRYPE_GO_PROXY}/github.com/glebarez/go-sqlite/@v/v1.23.0.mod
		-> grype-go-github.com%2Fglebarez%2Fgo-sqlite%2F@v%2Fv1.23.0.mod
	${GRYPE_GO_PROXY}/github.com/glebarez/go-sqlite/@v/v1.23.0.zip
		-> grype-go-github.com%2Fglebarez%2Fgo-sqlite%2F@v%2Fv1.23.0.zip
	${GRYPE_GO_PROXY}/github.com/glebarez/sqlite/@v/v1.11.0.mod
		-> grype-go-github.com%2Fglebarez%2Fsqlite%2F@v%2Fv1.11.0.mod
	${GRYPE_GO_PROXY}/github.com/glebarez/sqlite/@v/v1.11.0.zip
		-> grype-go-github.com%2Fglebarez%2Fsqlite%2F@v%2Fv1.11.0.zip
	${GRYPE_GO_PROXY}/github.com/go-git/gcfg/@v/v1.5.1-0.20230307220236-3a3c6141e376.mod
		-> grype-go-github.com%2Fgo-git%2Fgcfg%2F@v%2Fv1.5.1-0.20230307220236-3a3c6141e376.mod
	${GRYPE_GO_PROXY}/github.com/go-git/gcfg/@v/v1.5.1-0.20230307220236-3a3c6141e376.zip
		-> grype-go-github.com%2Fgo-git%2Fgcfg%2F@v%2Fv1.5.1-0.20230307220236-3a3c6141e376.zip
	${GRYPE_GO_PROXY}/github.com/go-git/go-billy/v5/@v/v5.9.2.mod
		-> grype-go-github.com%2Fgo-git%2Fgo-billy%2Fv5%2F@v%2Fv5.9.2.mod
	${GRYPE_GO_PROXY}/github.com/go-git/go-billy/v5/@v/v5.9.2.zip
		-> grype-go-github.com%2Fgo-git%2Fgo-billy%2Fv5%2F@v%2Fv5.9.2.zip
	${GRYPE_GO_PROXY}/github.com/go-git/go-git/v5/@v/v5.19.3.mod
		-> grype-go-github.com%2Fgo-git%2Fgo-git%2Fv5%2F@v%2Fv5.19.3.mod
	${GRYPE_GO_PROXY}/github.com/go-git/go-git/v5/@v/v5.19.3.zip
		-> grype-go-github.com%2Fgo-git%2Fgo-git%2Fv5%2F@v%2Fv5.19.3.zip
	${GRYPE_GO_PROXY}/github.com/go-jose/go-jose/v4/@v/v4.1.7.mod
		-> grype-go-github.com%2Fgo-jose%2Fgo-jose%2Fv4%2F@v%2Fv4.1.7.mod
	${GRYPE_GO_PROXY}/github.com/go-jose/go-jose/v4/@v/v4.1.7.zip
		-> grype-go-github.com%2Fgo-jose%2Fgo-jose%2Fv4%2F@v%2Fv4.1.7.zip
	${GRYPE_GO_PROXY}/github.com/go-logr/logr/@v/v1.4.4.mod
		-> grype-go-github.com%2Fgo-logr%2Flogr%2F@v%2Fv1.4.4.mod
	${GRYPE_GO_PROXY}/github.com/go-logr/logr/@v/v1.4.4.zip
		-> grype-go-github.com%2Fgo-logr%2Flogr%2F@v%2Fv1.4.4.zip
	${GRYPE_GO_PROXY}/github.com/go-logr/stdr/@v/v1.2.2.mod
		-> grype-go-github.com%2Fgo-logr%2Fstdr%2F@v%2Fv1.2.2.mod
	${GRYPE_GO_PROXY}/github.com/go-logr/stdr/@v/v1.2.2.zip
		-> grype-go-github.com%2Fgo-logr%2Fstdr%2F@v%2Fv1.2.2.zip
	${GRYPE_GO_PROXY}/github.com/go-restruct/restruct/@v/v1.2.0-alpha.mod
		-> grype-go-github.com%2Fgo-restruct%2Frestruct%2F@v%2Fv1.2.0-alpha.mod
	${GRYPE_GO_PROXY}/github.com/go-restruct/restruct/@v/v1.2.0-alpha.zip
		-> grype-go-github.com%2Fgo-restruct%2Frestruct%2F@v%2Fv1.2.0-alpha.zip
	${GRYPE_GO_PROXY}/github.com/go-test/deep/@v/v1.1.2.mod
		-> grype-go-github.com%2Fgo-test%2Fdeep%2F@v%2Fv1.1.2.mod
	${GRYPE_GO_PROXY}/github.com/go-test/deep/@v/v1.1.2.zip
		-> grype-go-github.com%2Fgo-test%2Fdeep%2F@v%2Fv1.1.2.zip
	${GRYPE_GO_PROXY}/github.com/go-viper/mapstructure/v2/@v/v2.5.0.mod
		-> grype-go-github.com%2Fgo-viper%2Fmapstructure%2Fv2%2F@v%2Fv2.5.0.mod
	${GRYPE_GO_PROXY}/github.com/go-viper/mapstructure/v2/@v/v2.5.0.zip
		-> grype-go-github.com%2Fgo-viper%2Fmapstructure%2Fv2%2F@v%2Fv2.5.0.zip
	${GRYPE_GO_PROXY}/github.com/goccy/go-yaml/@v/v1.19.2.mod
		-> grype-go-github.com%2Fgoccy%2Fgo-yaml%2F@v%2Fv1.19.2.mod
	${GRYPE_GO_PROXY}/github.com/goccy/go-yaml/@v/v1.19.2.zip
		-> grype-go-github.com%2Fgoccy%2Fgo-yaml%2F@v%2Fv1.19.2.zip
	${GRYPE_GO_PROXY}/github.com/gocsaf/csaf/v3/@v/v3.7.1.mod
		-> grype-go-github.com%2Fgocsaf%2Fcsaf%2Fv3%2F@v%2Fv3.7.1.mod
	${GRYPE_GO_PROXY}/github.com/gocsaf/csaf/v3/@v/v3.7.1.zip
		-> grype-go-github.com%2Fgocsaf%2Fcsaf%2Fv3%2F@v%2Fv3.7.1.zip
	${GRYPE_GO_PROXY}/github.com/gohugoio/hashstructure/@v/v0.6.0.mod
		-> grype-go-github.com%2Fgohugoio%2Fhashstructure%2F@v%2Fv0.6.0.mod
	${GRYPE_GO_PROXY}/github.com/gohugoio/hashstructure/@v/v0.6.0.zip
		-> grype-go-github.com%2Fgohugoio%2Fhashstructure%2F@v%2Fv0.6.0.zip
	${GRYPE_GO_PROXY}/github.com/golang/groupcache/@v/v0.0.0-20241129210726-2c02b8208cf8.mod
		-> grype-go-github.com%2Fgolang%2Fgroupcache%2F@v%2Fv0.0.0-20241129210726-2c02b8208cf8.mod
	${GRYPE_GO_PROXY}/github.com/golang/groupcache/@v/v0.0.0-20241129210726-2c02b8208cf8.zip
		-> grype-go-github.com%2Fgolang%2Fgroupcache%2F@v%2Fv0.0.0-20241129210726-2c02b8208cf8.zip
	${GRYPE_GO_PROXY}/github.com/google/go-cmp/@v/v0.7.0.mod
		-> grype-go-github.com%2Fgoogle%2Fgo-cmp%2F@v%2Fv0.7.0.mod
	${GRYPE_GO_PROXY}/github.com/google/go-cmp/@v/v0.7.0.zip
		-> grype-go-github.com%2Fgoogle%2Fgo-cmp%2F@v%2Fv0.7.0.zip
	${GRYPE_GO_PROXY}/github.com/google/go-containerregistry/@v/v0.22.1.mod
		-> grype-go-github.com%2Fgoogle%2Fgo-containerregistry%2F@v%2Fv0.22.1.mod
	${GRYPE_GO_PROXY}/github.com/google/go-containerregistry/@v/v0.22.1.zip
		-> grype-go-github.com%2Fgoogle%2Fgo-containerregistry%2F@v%2Fv0.22.1.zip
	${GRYPE_GO_PROXY}/github.com/google/go-intervals/@v/v0.0.2.mod
		-> grype-go-github.com%2Fgoogle%2Fgo-intervals%2F@v%2Fv0.0.2.mod
	${GRYPE_GO_PROXY}/github.com/google/go-intervals/@v/v0.0.2.zip
		-> grype-go-github.com%2Fgoogle%2Fgo-intervals%2F@v%2Fv0.0.2.zip
	${GRYPE_GO_PROXY}/github.com/google/licensecheck/@v/v0.3.1.mod
		-> grype-go-github.com%2Fgoogle%2Flicensecheck%2F@v%2Fv0.3.1.mod
	${GRYPE_GO_PROXY}/github.com/google/licensecheck/@v/v0.3.1.zip
		-> grype-go-github.com%2Fgoogle%2Flicensecheck%2F@v%2Fv0.3.1.zip
	${GRYPE_GO_PROXY}/github.com/google/pprof/@v/v0.0.0-20261016150608-1facf8f91b50.mod
		-> grype-go-github.com%2Fgoogle%2Fpprof%2F@v%2Fv0.0.0-20261016150608-1facf8f91b50.mod
	${GRYPE_GO_PROXY}/github.com/google/pprof/@v/v0.0.0-20261016150608-1facf8f91b50.zip
		-> grype-go-github.com%2Fgoogle%2Fpprof%2F@v%2Fv0.0.0-20261016150608-1facf8f91b50.zip
	${GRYPE_GO_PROXY}/github.com/google/s2a-go/@v/v0.1.10.mod
		-> grype-go-github.com%2Fgoogle%2Fs2a-go%2F@v%2Fv0.1.10.mod
	${GRYPE_GO_PROXY}/github.com/google/s2a-go/@v/v0.1.10.zip
		-> grype-go-github.com%2Fgoogle%2Fs2a-go%2F@v%2Fv0.1.10.zip
	${GRYPE_GO_PROXY}/github.com/google/shlex/@v/v0.0.0-20191202100458-e7afc7fbc510.mod
		-> grype-go-github.com%2Fgoogle%2Fshlex%2F@v%2Fv0.0.0-20191202100458-e7afc7fbc510.mod
	${GRYPE_GO_PROXY}/github.com/google/shlex/@v/v0.0.0-20191202100458-e7afc7fbc510.zip
		-> grype-go-github.com%2Fgoogle%2Fshlex%2F@v%2Fv0.0.0-20191202100458-e7afc7fbc510.zip
	${GRYPE_GO_PROXY}/github.com/google/uuid/@v/v1.6.0.mod
		-> grype-go-github.com%2Fgoogle%2Fuuid%2F@v%2Fv1.6.0.mod
	${GRYPE_GO_PROXY}/github.com/google/uuid/@v/v1.6.0.zip
		-> grype-go-github.com%2Fgoogle%2Fuuid%2F@v%2Fv1.6.0.zip
	${GRYPE_GO_PROXY}/github.com/googleapis/enterprise-certificate-proxy/@v/v0.3.22.mod
		-> grype-go-github.com%2Fgoogleapis%2Fenterprise-certificate-proxy%2F@v%2Fv0.3.22.mod
	${GRYPE_GO_PROXY}/github.com/googleapis/enterprise-certificate-proxy/@v/v0.3.22.zip
		-> grype-go-github.com%2Fgoogleapis%2Fenterprise-certificate-proxy%2F@v%2Fv0.3.22.zip
	${GRYPE_GO_PROXY}/github.com/googleapis/gax-go/v2/@v/v2.24.1.mod
		-> grype-go-github.com%2Fgoogleapis%2Fgax-go%2Fv2%2F@v%2Fv2.24.1.mod
	${GRYPE_GO_PROXY}/github.com/googleapis/gax-go/v2/@v/v2.24.1.zip
		-> grype-go-github.com%2Fgoogleapis%2Fgax-go%2Fv2%2F@v%2Fv2.24.1.zip
	${GRYPE_GO_PROXY}/github.com/gookit/color/@v/v1.6.3.mod
		-> grype-go-github.com%2Fgookit%2Fcolor%2F@v%2Fv1.6.3.mod
	${GRYPE_GO_PROXY}/github.com/gookit/color/@v/v1.6.3.zip
		-> grype-go-github.com%2Fgookit%2Fcolor%2F@v%2Fv1.6.3.zip
	${GRYPE_GO_PROXY}/github.com/gpustack/gguf-parser-go/@v/v0.28.4.mod
		-> grype-go-github.com%2Fgpustack%2Fgguf-parser-go%2F@v%2Fv0.28.4.mod
	${GRYPE_GO_PROXY}/github.com/gpustack/gguf-parser-go/@v/v0.28.4.zip
		-> grype-go-github.com%2Fgpustack%2Fgguf-parser-go%2F@v%2Fv0.28.4.zip
	${GRYPE_GO_PROXY}/github.com/hako/durafmt/@v/v0.0.0-20210608085754-5c1018a4e16b.mod
		-> grype-go-github.com%2Fhako%2Fdurafmt%2F@v%2Fv0.0.0-20210608085754-5c1018a4e16b.mod
	${GRYPE_GO_PROXY}/github.com/hako/durafmt/@v/v0.0.0-20210608085754-5c1018a4e16b.zip
		-> grype-go-github.com%2Fhako%2Fdurafmt%2F@v%2Fv0.0.0-20210608085754-5c1018a4e16b.zip
	${GRYPE_GO_PROXY}/github.com/hashicorp/aws-sdk-go-base/v2/@v/v2.0.0-beta.74.mod
		-> grype-go-github.com%2Fhashicorp%2Faws-sdk-go-base%2Fv2%2F@v%2Fv2.0.0-beta.74.mod
	${GRYPE_GO_PROXY}/github.com/hashicorp/aws-sdk-go-base/v2/@v/v2.0.0-beta.74.zip
		-> grype-go-github.com%2Fhashicorp%2Faws-sdk-go-base%2Fv2%2F@v%2Fv2.0.0-beta.74.zip
	${GRYPE_GO_PROXY}/github.com/hashicorp/errwrap/@v/v1.1.0.mod
		-> grype-go-github.com%2Fhashicorp%2Ferrwrap%2F@v%2Fv1.1.0.mod
	${GRYPE_GO_PROXY}/github.com/hashicorp/errwrap/@v/v1.1.0.zip
		-> grype-go-github.com%2Fhashicorp%2Ferrwrap%2F@v%2Fv1.1.0.zip
	${GRYPE_GO_PROXY}/github.com/hashicorp/go-cleanhttp/@v/v0.5.2.mod
		-> grype-go-github.com%2Fhashicorp%2Fgo-cleanhttp%2F@v%2Fv0.5.2.mod
	${GRYPE_GO_PROXY}/github.com/hashicorp/go-cleanhttp/@v/v0.5.2.zip
		-> grype-go-github.com%2Fhashicorp%2Fgo-cleanhttp%2F@v%2Fv0.5.2.zip
	${GRYPE_GO_PROXY}/github.com/hashicorp/go-getter/@v/v1.8.10.mod
		-> grype-go-github.com%2Fhashicorp%2Fgo-getter%2F@v%2Fv1.8.10.mod
	${GRYPE_GO_PROXY}/github.com/hashicorp/go-getter/@v/v1.8.10.zip
		-> grype-go-github.com%2Fhashicorp%2Fgo-getter%2F@v%2Fv1.8.10.zip
	${GRYPE_GO_PROXY}/github.com/hashicorp/go-multierror/@v/v1.1.1.mod
		-> grype-go-github.com%2Fhashicorp%2Fgo-multierror%2F@v%2Fv1.1.1.mod
	${GRYPE_GO_PROXY}/github.com/hashicorp/go-multierror/@v/v1.1.1.zip
		-> grype-go-github.com%2Fhashicorp%2Fgo-multierror%2F@v%2Fv1.1.1.zip
	${GRYPE_GO_PROXY}/github.com/hashicorp/go-version/@v/v1.9.0.mod
		-> grype-go-github.com%2Fhashicorp%2Fgo-version%2F@v%2Fv1.9.0.mod
	${GRYPE_GO_PROXY}/github.com/hashicorp/go-version/@v/v1.9.0.zip
		-> grype-go-github.com%2Fhashicorp%2Fgo-version%2F@v%2Fv1.9.0.zip
	${GRYPE_GO_PROXY}/github.com/hashicorp/golang-lru/v2/@v/v2.0.7.mod
		-> grype-go-github.com%2Fhashicorp%2Fgolang-lru%2Fv2%2F@v%2Fv2.0.7.mod
	${GRYPE_GO_PROXY}/github.com/hashicorp/golang-lru/v2/@v/v2.0.7.zip
		-> grype-go-github.com%2Fhashicorp%2Fgolang-lru%2Fv2%2F@v%2Fv2.0.7.zip
	${GRYPE_GO_PROXY}/github.com/hashicorp/hcl/v2/@v/v2.25.0.mod
		-> grype-go-github.com%2Fhashicorp%2Fhcl%2Fv2%2F@v%2Fv2.25.0.mod
	${GRYPE_GO_PROXY}/github.com/hashicorp/hcl/v2/@v/v2.25.0.zip
		-> grype-go-github.com%2Fhashicorp%2Fhcl%2Fv2%2F@v%2Fv2.25.0.zip
	${GRYPE_GO_PROXY}/github.com/henvic/httpretty/@v/v0.1.4.mod
		-> grype-go-github.com%2Fhenvic%2Fhttpretty%2F@v%2Fv0.1.4.mod
	${GRYPE_GO_PROXY}/github.com/henvic/httpretty/@v/v0.1.4.zip
		-> grype-go-github.com%2Fhenvic%2Fhttpretty%2F@v%2Fv0.1.4.zip
	${GRYPE_GO_PROXY}/github.com/huandu/xstrings/@v/v1.5.0.mod
		-> grype-go-github.com%2Fhuandu%2Fxstrings%2F@v%2Fv1.5.0.mod
	${GRYPE_GO_PROXY}/github.com/huandu/xstrings/@v/v1.5.0.zip
		-> grype-go-github.com%2Fhuandu%2Fxstrings%2F@v%2Fv1.5.0.zip
	${GRYPE_GO_PROXY}/github.com/iancoleman/strcase/@v/v0.3.0.mod
		-> grype-go-github.com%2Fiancoleman%2Fstrcase%2F@v%2Fv0.3.0.mod
	${GRYPE_GO_PROXY}/github.com/iancoleman/strcase/@v/v0.3.0.zip
		-> grype-go-github.com%2Fiancoleman%2Fstrcase%2F@v%2Fv0.3.0.zip
	${GRYPE_GO_PROXY}/github.com/in-toto/attestation/@v/v1.2.0.mod
		-> grype-go-github.com%2Fin-toto%2Fattestation%2F@v%2Fv1.2.0.mod
	${GRYPE_GO_PROXY}/github.com/in-toto/attestation/@v/v1.2.0.zip
		-> grype-go-github.com%2Fin-toto%2Fattestation%2F@v%2Fv1.2.0.zip
	${GRYPE_GO_PROXY}/github.com/inconshreveable/mousetrap/@v/v1.1.0.mod
		-> grype-go-github.com%2Finconshreveable%2Fmousetrap%2F@v%2Fv1.1.0.mod
	${GRYPE_GO_PROXY}/github.com/inconshreveable/mousetrap/@v/v1.1.0.zip
		-> grype-go-github.com%2Finconshreveable%2Fmousetrap%2F@v%2Fv1.1.0.zip
	${GRYPE_GO_PROXY}/github.com/invopop/jsonschema/@v/v0.14.0.mod
		-> grype-go-github.com%2Finvopop%2Fjsonschema%2F@v%2Fv0.14.0.mod
	${GRYPE_GO_PROXY}/github.com/invopop/jsonschema/@v/v0.14.0.zip
		-> grype-go-github.com%2Finvopop%2Fjsonschema%2F@v%2Fv0.14.0.zip
	${GRYPE_GO_PROXY}/github.com/jbenet/go-context/@v/v0.0.0-20150711004518-d14ea06fba99.mod
		-> grype-go-github.com%2Fjbenet%2Fgo-context%2F@v%2Fv0.0.0-20150711004518-d14ea06fba99.mod
	${GRYPE_GO_PROXY}/github.com/jbenet/go-context/@v/v0.0.0-20150711004518-d14ea06fba99.zip
		-> grype-go-github.com%2Fjbenet%2Fgo-context%2F@v%2Fv0.0.0-20150711004518-d14ea06fba99.zip
	${GRYPE_GO_PROXY}/github.com/jinzhu/copier/@v/v0.4.0.mod
		-> grype-go-github.com%2Fjinzhu%2Fcopier%2F@v%2Fv0.4.0.mod
	${GRYPE_GO_PROXY}/github.com/jinzhu/copier/@v/v0.4.0.zip
		-> grype-go-github.com%2Fjinzhu%2Fcopier%2F@v%2Fv0.4.0.zip
	${GRYPE_GO_PROXY}/github.com/jinzhu/inflection/@v/v1.0.0.mod
		-> grype-go-github.com%2Fjinzhu%2Finflection%2F@v%2Fv1.0.0.mod
	${GRYPE_GO_PROXY}/github.com/jinzhu/inflection/@v/v1.0.0.zip
		-> grype-go-github.com%2Fjinzhu%2Finflection%2F@v%2Fv1.0.0.zip
	${GRYPE_GO_PROXY}/github.com/jinzhu/now/@v/v1.1.5.mod
		-> grype-go-github.com%2Fjinzhu%2Fnow%2F@v%2Fv1.1.5.mod
	${GRYPE_GO_PROXY}/github.com/jinzhu/now/@v/v1.1.5.zip
		-> grype-go-github.com%2Fjinzhu%2Fnow%2F@v%2Fv1.1.5.zip
	${GRYPE_GO_PROXY}/github.com/json-iterator/go/@v/v1.1.12.mod
		-> grype-go-github.com%2Fjson-iterator%2Fgo%2F@v%2Fv1.1.12.mod
	${GRYPE_GO_PROXY}/github.com/json-iterator/go/@v/v1.1.12.zip
		-> grype-go-github.com%2Fjson-iterator%2Fgo%2F@v%2Fv1.1.12.zip
	${GRYPE_GO_PROXY}/github.com/kastenhq/goversion/@v/v0.0.0-20230811215019-93b2f8823953.mod
		-> grype-go-github.com%2Fkastenhq%2Fgoversion%2F@v%2Fv0.0.0-20230811215019-93b2f8823953.mod
	${GRYPE_GO_PROXY}/github.com/kastenhq/goversion/@v/v0.0.0-20230811215019-93b2f8823953.zip
		-> grype-go-github.com%2Fkastenhq%2Fgoversion%2F@v%2Fv0.0.0-20230811215019-93b2f8823953.zip
	${GRYPE_GO_PROXY}/github.com/kevinburke/ssh_config/@v/v1.2.0.mod
		-> grype-go-github.com%2Fkevinburke%2Fssh_config%2F@v%2Fv1.2.0.mod
	${GRYPE_GO_PROXY}/github.com/kevinburke/ssh_config/@v/v1.2.0.zip
		-> grype-go-github.com%2Fkevinburke%2Fssh_config%2F@v%2Fv1.2.0.zip
	${GRYPE_GO_PROXY}/github.com/klauspost/compress/@v/v1.20.5.mod
		-> grype-go-github.com%2Fklauspost%2Fcompress%2F@v%2Fv1.20.5.mod
	${GRYPE_GO_PROXY}/github.com/klauspost/compress/@v/v1.20.5.zip
		-> grype-go-github.com%2Fklauspost%2Fcompress%2F@v%2Fv1.20.5.zip
	${GRYPE_GO_PROXY}/github.com/klauspost/pgzip/@v/v1.2.7.mod
		-> grype-go-github.com%2Fklauspost%2Fpgzip%2F@v%2Fv1.2.7.mod
	${GRYPE_GO_PROXY}/github.com/klauspost/pgzip/@v/v1.2.7.zip
		-> grype-go-github.com%2Fklauspost%2Fpgzip%2F@v%2Fv1.2.7.zip
	${GRYPE_GO_PROXY}/github.com/knqyf263/go-apk-version/@v/v0.0.0-20200609155635-041fdbb8563f.mod
		-> grype-go-github.com%2Fknqyf263%2Fgo-apk-version%2F@v%2Fv0.0.0-20200609155635-041fdbb8563f.mod
	${GRYPE_GO_PROXY}/github.com/knqyf263/go-apk-version/@v/v0.0.0-20200609155635-041fdbb8563f.zip
		-> grype-go-github.com%2Fknqyf263%2Fgo-apk-version%2F@v%2Fv0.0.0-20200609155635-041fdbb8563f.zip
	${GRYPE_GO_PROXY}/github.com/knqyf263/go-deb-version/@v/v0.0.0-20241115132648-6f4aee6ccd23.mod
		-> grype-go-github.com%2Fknqyf263%2Fgo-deb-version%2F@v%2Fv0.0.0-20241115132648-6f4aee6ccd23.mod
	${GRYPE_GO_PROXY}/github.com/knqyf263/go-deb-version/@v/v0.0.0-20241115132648-6f4aee6ccd23.zip
		-> grype-go-github.com%2Fknqyf263%2Fgo-deb-version%2F@v%2Fv0.0.0-20241115132648-6f4aee6ccd23.zip
	${GRYPE_GO_PROXY}/github.com/kr/pretty/@v/v0.3.1.mod
		-> grype-go-github.com%2Fkr%2Fpretty%2F@v%2Fv0.3.1.mod
	${GRYPE_GO_PROXY}/github.com/kr/pretty/@v/v0.3.1.zip
		-> grype-go-github.com%2Fkr%2Fpretty%2F@v%2Fv0.3.1.zip
	${GRYPE_GO_PROXY}/github.com/kr/text/@v/v0.2.0.mod
		-> grype-go-github.com%2Fkr%2Ftext%2F@v%2Fv0.2.0.mod
	${GRYPE_GO_PROXY}/github.com/kr/text/@v/v0.2.0.zip
		-> grype-go-github.com%2Fkr%2Ftext%2F@v%2Fv0.2.0.zip
	${GRYPE_GO_PROXY}/github.com/lucasb-eyer/go-colorful/@v/v1.3.0.mod
		-> grype-go-github.com%2Flucasb-eyer%2Fgo-colorful%2F@v%2Fv1.3.0.mod
	${GRYPE_GO_PROXY}/github.com/lucasb-eyer/go-colorful/@v/v1.3.0.zip
		-> grype-go-github.com%2Flucasb-eyer%2Fgo-colorful%2F@v%2Fv1.3.0.zip
	${GRYPE_GO_PROXY}/github.com/maruel/natural/@v/v1.3.0.mod
		-> grype-go-github.com%2Fmaruel%2Fnatural%2F@v%2Fv1.3.0.mod
	${GRYPE_GO_PROXY}/github.com/maruel/natural/@v/v1.3.0.zip
		-> grype-go-github.com%2Fmaruel%2Fnatural%2F@v%2Fv1.3.0.zip
	${GRYPE_GO_PROXY}/github.com/masahiro331/go-mvn-version/@v/v0.0.0-20250131095131-f4974fa13b8a.mod
		-> grype-go-github.com%2Fmasahiro331%2Fgo-mvn-version%2F@v%2Fv0.0.0-20250131095131-f4974fa13b8a.mod
	${GRYPE_GO_PROXY}/github.com/masahiro331/go-mvn-version/@v/v0.0.0-20250131095131-f4974fa13b8a.zip
		-> grype-go-github.com%2Fmasahiro331%2Fgo-mvn-version%2F@v%2Fv0.0.0-20250131095131-f4974fa13b8a.zip
	${GRYPE_GO_PROXY}/github.com/mattn/go-colorable/@v/v0.1.14.mod
		-> grype-go-github.com%2Fmattn%2Fgo-colorable%2F@v%2Fv0.1.14.mod
	${GRYPE_GO_PROXY}/github.com/mattn/go-colorable/@v/v0.1.14.zip
		-> grype-go-github.com%2Fmattn%2Fgo-colorable%2F@v%2Fv0.1.14.zip
	${GRYPE_GO_PROXY}/github.com/mattn/go-isatty/@v/v0.0.24.mod
		-> grype-go-github.com%2Fmattn%2Fgo-isatty%2F@v%2Fv0.0.24.mod
	${GRYPE_GO_PROXY}/github.com/mattn/go-isatty/@v/v0.0.24.zip
		-> grype-go-github.com%2Fmattn%2Fgo-isatty%2F@v%2Fv0.0.24.zip
	${GRYPE_GO_PROXY}/github.com/mattn/go-localereader/@v/v0.0.2-0.20220822084749-2491eb6c1c75.mod
		-> grype-go-github.com%2Fmattn%2Fgo-localereader%2F@v%2Fv0.0.2-0.20220822084749-2491eb6c1c75.mod
	${GRYPE_GO_PROXY}/github.com/mattn/go-localereader/@v/v0.0.2-0.20220822084749-2491eb6c1c75.zip
		-> grype-go-github.com%2Fmattn%2Fgo-localereader%2F@v%2Fv0.0.2-0.20220822084749-2491eb6c1c75.zip
	${GRYPE_GO_PROXY}/github.com/mattn/go-runewidth/@v/v0.0.31.mod
		-> grype-go-github.com%2Fmattn%2Fgo-runewidth%2F@v%2Fv0.0.31.mod
	${GRYPE_GO_PROXY}/github.com/mattn/go-runewidth/@v/v0.0.31.zip
		-> grype-go-github.com%2Fmattn%2Fgo-runewidth%2F@v%2Fv0.0.31.zip
	${GRYPE_GO_PROXY}/github.com/mattn/go-sqlite3/@v/v1.14.52.mod
		-> grype-go-github.com%2Fmattn%2Fgo-sqlite3%2F@v%2Fv1.14.52.mod
	${GRYPE_GO_PROXY}/github.com/mattn/go-sqlite3/@v/v1.14.52.zip
		-> grype-go-github.com%2Fmattn%2Fgo-sqlite3%2F@v%2Fv1.14.52.zip
	${GRYPE_GO_PROXY}/github.com/mgutz/ansi/@v/v0.0.0-20200706080929-d51e80ef957d.mod
		-> grype-go-github.com%2Fmgutz%2Fansi%2F@v%2Fv0.0.0-20200706080929-d51e80ef957d.mod
	${GRYPE_GO_PROXY}/github.com/mgutz/ansi/@v/v0.0.0-20200706080929-d51e80ef957d.zip
		-> grype-go-github.com%2Fmgutz%2Fansi%2F@v%2Fv0.0.0-20200706080929-d51e80ef957d.zip
	${GRYPE_GO_PROXY}/github.com/mholt/archives/@v/v0.1.5.mod
		-> grype-go-github.com%2Fmholt%2Farchives%2F@v%2Fv0.1.5.mod
	${GRYPE_GO_PROXY}/github.com/mholt/archives/@v/v0.1.5.zip
		-> grype-go-github.com%2Fmholt%2Farchives%2F@v%2Fv0.1.5.zip
	${GRYPE_GO_PROXY}/github.com/miekg/pkcs11/@v/v1.1.2.mod
		-> grype-go-github.com%2Fmiekg%2Fpkcs11%2F@v%2Fv1.1.2.mod
	${GRYPE_GO_PROXY}/github.com/miekg/pkcs11/@v/v1.1.2.zip
		-> grype-go-github.com%2Fmiekg%2Fpkcs11%2F@v%2Fv1.1.2.zip
	${GRYPE_GO_PROXY}/github.com/mikelolasagasti/xz/@v/v1.0.1.mod
		-> grype-go-github.com%2Fmikelolasagasti%2Fxz%2F@v%2Fv1.0.1.mod
	${GRYPE_GO_PROXY}/github.com/mikelolasagasti/xz/@v/v1.0.1.zip
		-> grype-go-github.com%2Fmikelolasagasti%2Fxz%2F@v%2Fv1.0.1.zip
	${GRYPE_GO_PROXY}/github.com/minio/minlz/@v/v1.0.1.mod
		-> grype-go-github.com%2Fminio%2Fminlz%2F@v%2Fv1.0.1.mod
	${GRYPE_GO_PROXY}/github.com/minio/minlz/@v/v1.0.1.zip
		-> grype-go-github.com%2Fminio%2Fminlz%2F@v%2Fv1.0.1.zip
	${GRYPE_GO_PROXY}/github.com/mistifyio/go-zfs/v4/@v/v4.0.0.mod
		-> grype-go-github.com%2Fmistifyio%2Fgo-zfs%2Fv4%2F@v%2Fv4.0.0.mod
	${GRYPE_GO_PROXY}/github.com/mistifyio/go-zfs/v4/@v/v4.0.0.zip
		-> grype-go-github.com%2Fmistifyio%2Fgo-zfs%2Fv4%2F@v%2Fv4.0.0.zip
	${GRYPE_GO_PROXY}/github.com/mitchellh/copystructure/@v/v1.2.0.mod
		-> grype-go-github.com%2Fmitchellh%2Fcopystructure%2F@v%2Fv1.2.0.mod
	${GRYPE_GO_PROXY}/github.com/mitchellh/copystructure/@v/v1.2.0.zip
		-> grype-go-github.com%2Fmitchellh%2Fcopystructure%2F@v%2Fv1.2.0.zip
	${GRYPE_GO_PROXY}/github.com/mitchellh/go-homedir/@v/v1.1.0.mod
		-> grype-go-github.com%2Fmitchellh%2Fgo-homedir%2F@v%2Fv1.1.0.mod
	${GRYPE_GO_PROXY}/github.com/mitchellh/go-homedir/@v/v1.1.0.zip
		-> grype-go-github.com%2Fmitchellh%2Fgo-homedir%2F@v%2Fv1.1.0.zip
	${GRYPE_GO_PROXY}/github.com/mitchellh/go-wordwrap/@v/v1.0.1.mod
		-> grype-go-github.com%2Fmitchellh%2Fgo-wordwrap%2F@v%2Fv1.0.1.mod
	${GRYPE_GO_PROXY}/github.com/mitchellh/go-wordwrap/@v/v1.0.1.zip
		-> grype-go-github.com%2Fmitchellh%2Fgo-wordwrap%2F@v%2Fv1.0.1.zip
	${GRYPE_GO_PROXY}/github.com/mitchellh/reflectwalk/@v/v1.0.2.mod
		-> grype-go-github.com%2Fmitchellh%2Freflectwalk%2F@v%2Fv1.0.2.mod
	${GRYPE_GO_PROXY}/github.com/mitchellh/reflectwalk/@v/v1.0.2.zip
		-> grype-go-github.com%2Fmitchellh%2Freflectwalk%2F@v%2Fv1.0.2.zip
	${GRYPE_GO_PROXY}/github.com/moby/docker-image-spec/@v/v1.3.1.mod
		-> grype-go-github.com%2Fmoby%2Fdocker-image-spec%2F@v%2Fv1.3.1.mod
	${GRYPE_GO_PROXY}/github.com/moby/docker-image-spec/@v/v1.3.1.zip
		-> grype-go-github.com%2Fmoby%2Fdocker-image-spec%2F@v%2Fv1.3.1.zip
	${GRYPE_GO_PROXY}/github.com/moby/locker/@v/v1.0.1.mod
		-> grype-go-github.com%2Fmoby%2Flocker%2F@v%2Fv1.0.1.mod
	${GRYPE_GO_PROXY}/github.com/moby/locker/@v/v1.0.1.zip
		-> grype-go-github.com%2Fmoby%2Flocker%2F@v%2Fv1.0.1.zip
	${GRYPE_GO_PROXY}/github.com/moby/moby/api/@v/v1.57.0.mod
		-> grype-go-github.com%2Fmoby%2Fmoby%2Fapi%2F@v%2Fv1.57.0.mod
	${GRYPE_GO_PROXY}/github.com/moby/moby/api/@v/v1.57.0.zip
		-> grype-go-github.com%2Fmoby%2Fmoby%2Fapi%2F@v%2Fv1.57.0.zip
	${GRYPE_GO_PROXY}/github.com/moby/moby/client/@v/v0.6.3.mod
		-> grype-go-github.com%2Fmoby%2Fmoby%2Fclient%2F@v%2Fv0.6.3.mod
	${GRYPE_GO_PROXY}/github.com/moby/moby/client/@v/v0.6.3.zip
		-> grype-go-github.com%2Fmoby%2Fmoby%2Fclient%2F@v%2Fv0.6.3.zip
	${GRYPE_GO_PROXY}/github.com/moby/sys/capability/@v/v0.4.0.mod
		-> grype-go-github.com%2Fmoby%2Fsys%2Fcapability%2F@v%2Fv0.4.0.mod
	${GRYPE_GO_PROXY}/github.com/moby/sys/capability/@v/v0.4.0.zip
		-> grype-go-github.com%2Fmoby%2Fsys%2Fcapability%2F@v%2Fv0.4.0.zip
	${GRYPE_GO_PROXY}/github.com/moby/sys/mountinfo/@v/v0.7.3.mod
		-> grype-go-github.com%2Fmoby%2Fsys%2Fmountinfo%2F@v%2Fv0.7.3.mod
	${GRYPE_GO_PROXY}/github.com/moby/sys/mountinfo/@v/v0.7.3.zip
		-> grype-go-github.com%2Fmoby%2Fsys%2Fmountinfo%2F@v%2Fv0.7.3.zip
	${GRYPE_GO_PROXY}/github.com/moby/sys/signal/@v/v0.7.1.mod
		-> grype-go-github.com%2Fmoby%2Fsys%2Fsignal%2F@v%2Fv0.7.1.mod
	${GRYPE_GO_PROXY}/github.com/moby/sys/signal/@v/v0.7.1.zip
		-> grype-go-github.com%2Fmoby%2Fsys%2Fsignal%2F@v%2Fv0.7.1.zip
	${GRYPE_GO_PROXY}/github.com/moby/sys/user/@v/v0.5.1.mod
		-> grype-go-github.com%2Fmoby%2Fsys%2Fuser%2F@v%2Fv0.5.1.mod
	${GRYPE_GO_PROXY}/github.com/moby/sys/user/@v/v0.5.1.zip
		-> grype-go-github.com%2Fmoby%2Fsys%2Fuser%2F@v%2Fv0.5.1.zip
	${GRYPE_GO_PROXY}/github.com/moby/sys/userns/@v/v0.2.1.mod
		-> grype-go-github.com%2Fmoby%2Fsys%2Fuserns%2F@v%2Fv0.2.1.mod
	${GRYPE_GO_PROXY}/github.com/moby/sys/userns/@v/v0.2.1.zip
		-> grype-go-github.com%2Fmoby%2Fsys%2Fuserns%2F@v%2Fv0.2.1.zip
	${GRYPE_GO_PROXY}/github.com/modern-go/concurrent/@v/v0.0.0-20180306012644-bacd9c7ef1dd.mod
		-> grype-go-github.com%2Fmodern-go%2Fconcurrent%2F@v%2Fv0.0.0-20180306012644-bacd9c7ef1dd.mod
	${GRYPE_GO_PROXY}/github.com/modern-go/concurrent/@v/v0.0.0-20180306012644-bacd9c7ef1dd.zip
		-> grype-go-github.com%2Fmodern-go%2Fconcurrent%2F@v%2Fv0.0.0-20180306012644-bacd9c7ef1dd.zip
	${GRYPE_GO_PROXY}/github.com/modern-go/reflect2/@v/v1.0.3-0.20250322232337-35a7c28c31ee.mod
		-> grype-go-github.com%2Fmodern-go%2Freflect2%2F@v%2Fv1.0.3-0.20250322232337-35a7c28c31ee.mod
	${GRYPE_GO_PROXY}/github.com/modern-go/reflect2/@v/v1.0.3-0.20250322232337-35a7c28c31ee.zip
		-> grype-go-github.com%2Fmodern-go%2Freflect2%2F@v%2Fv1.0.3-0.20250322232337-35a7c28c31ee.zip
	${GRYPE_GO_PROXY}/github.com/muesli/ansi/@v/v0.0.0-20230316100256-276c6243b2f6.mod
		-> grype-go-github.com%2Fmuesli%2Fansi%2F@v%2Fv0.0.0-20230316100256-276c6243b2f6.mod
	${GRYPE_GO_PROXY}/github.com/muesli/ansi/@v/v0.0.0-20230316100256-276c6243b2f6.zip
		-> grype-go-github.com%2Fmuesli%2Fansi%2F@v%2Fv0.0.0-20230316100256-276c6243b2f6.zip
	${GRYPE_GO_PROXY}/github.com/muesli/cancelreader/@v/v0.2.2.mod
		-> grype-go-github.com%2Fmuesli%2Fcancelreader%2F@v%2Fv0.2.2.mod
	${GRYPE_GO_PROXY}/github.com/muesli/cancelreader/@v/v0.2.2.zip
		-> grype-go-github.com%2Fmuesli%2Fcancelreader%2F@v%2Fv0.2.2.zip
	${GRYPE_GO_PROXY}/github.com/muesli/termenv/@v/v0.16.0.mod
		-> grype-go-github.com%2Fmuesli%2Ftermenv%2F@v%2Fv0.16.0.mod
	${GRYPE_GO_PROXY}/github.com/muesli/termenv/@v/v0.16.0.zip
		-> grype-go-github.com%2Fmuesli%2Ftermenv%2F@v%2Fv0.16.0.zip
	${GRYPE_GO_PROXY}/github.com/ncruces/go-strftime/@v/v1.1.0.mod
		-> grype-go-github.com%2Fncruces%2Fgo-strftime%2F@v%2Fv1.1.0.mod
	${GRYPE_GO_PROXY}/github.com/ncruces/go-strftime/@v/v1.1.0.zip
		-> grype-go-github.com%2Fncruces%2Fgo-strftime%2F@v%2Fv1.1.0.zip
	${GRYPE_GO_PROXY}/github.com/nix-community/go-nix/@v/v0.0.0-20250101154619-4bdde671e0a1.mod
		-> grype-go-github.com%2Fnix-community%2Fgo-nix%2F@v%2Fv0.0.0-20250101154619-4bdde671e0a1.mod
	${GRYPE_GO_PROXY}/github.com/nix-community/go-nix/@v/v0.0.0-20250101154619-4bdde671e0a1.zip
		-> grype-go-github.com%2Fnix-community%2Fgo-nix%2F@v%2Fv0.0.0-20250101154619-4bdde671e0a1.zip
	${GRYPE_GO_PROXY}/github.com/nwaples/rardecode/v2/@v/v2.4.1.mod
		-> grype-go-github.com%2Fnwaples%2Frardecode%2Fv2%2F@v%2Fv2.4.1.mod
	${GRYPE_GO_PROXY}/github.com/nwaples/rardecode/v2/@v/v2.4.1.zip
		-> grype-go-github.com%2Fnwaples%2Frardecode%2Fv2%2F@v%2Fv2.4.1.zip
	${GRYPE_GO_PROXY}/github.com/olekukonko/cat/@v/v0.0.0-20250911104152-50322a0618f6.mod
		-> grype-go-github.com%2Folekukonko%2Fcat%2F@v%2Fv0.0.0-20250911104152-50322a0618f6.mod
	${GRYPE_GO_PROXY}/github.com/olekukonko/cat/@v/v0.0.0-20250911104152-50322a0618f6.zip
		-> grype-go-github.com%2Folekukonko%2Fcat%2F@v%2Fv0.0.0-20250911104152-50322a0618f6.zip
	${GRYPE_GO_PROXY}/github.com/olekukonko/errors/@v/v1.2.0.mod
		-> grype-go-github.com%2Folekukonko%2Ferrors%2F@v%2Fv1.2.0.mod
	${GRYPE_GO_PROXY}/github.com/olekukonko/errors/@v/v1.2.0.zip
		-> grype-go-github.com%2Folekukonko%2Ferrors%2F@v%2Fv1.2.0.zip
	${GRYPE_GO_PROXY}/github.com/olekukonko/ll/@v/v0.1.6.mod
		-> grype-go-github.com%2Folekukonko%2Fll%2F@v%2Fv0.1.6.mod
	${GRYPE_GO_PROXY}/github.com/olekukonko/ll/@v/v0.1.6.zip
		-> grype-go-github.com%2Folekukonko%2Fll%2F@v%2Fv0.1.6.zip
	${GRYPE_GO_PROXY}/github.com/olekukonko/tablewriter/@v/v1.1.5.mod
		-> grype-go-github.com%2Folekukonko%2Ftablewriter%2F@v%2Fv1.1.5.mod
	${GRYPE_GO_PROXY}/github.com/olekukonko/tablewriter/@v/v1.1.5.zip
		-> grype-go-github.com%2Folekukonko%2Ftablewriter%2F@v%2Fv1.1.5.zip
	${GRYPE_GO_PROXY}/github.com/opencontainers/go-digest/@v/v1.0.0.mod
		-> grype-go-github.com%2Fopencontainers%2Fgo-digest%2F@v%2Fv1.0.0.mod
	${GRYPE_GO_PROXY}/github.com/opencontainers/go-digest/@v/v1.0.0.zip
		-> grype-go-github.com%2Fopencontainers%2Fgo-digest%2F@v%2Fv1.0.0.zip
	${GRYPE_GO_PROXY}/github.com/opencontainers/image-spec/@v/v1.1.1.mod
		-> grype-go-github.com%2Fopencontainers%2Fimage-spec%2F@v%2Fv1.1.1.mod
	${GRYPE_GO_PROXY}/github.com/opencontainers/image-spec/@v/v1.1.1.zip
		-> grype-go-github.com%2Fopencontainers%2Fimage-spec%2F@v%2Fv1.1.1.zip
	${GRYPE_GO_PROXY}/github.com/opencontainers/runtime-spec/@v/v1.3.0.mod
		-> grype-go-github.com%2Fopencontainers%2Fruntime-spec%2F@v%2Fv1.3.0.mod
	${GRYPE_GO_PROXY}/github.com/opencontainers/runtime-spec/@v/v1.3.0.zip
		-> grype-go-github.com%2Fopencontainers%2Fruntime-spec%2F@v%2Fv1.3.0.zip
	${GRYPE_GO_PROXY}/github.com/opencontainers/selinux/@v/v1.15.1.mod
		-> grype-go-github.com%2Fopencontainers%2Fselinux%2F@v%2Fv1.15.1.mod
	${GRYPE_GO_PROXY}/github.com/opencontainers/selinux/@v/v1.15.1.zip
		-> grype-go-github.com%2Fopencontainers%2Fselinux%2F@v%2Fv1.15.1.zip
	${GRYPE_GO_PROXY}/github.com/openvex/go-vex/@v/v0.2.9.mod
		-> grype-go-github.com%2Fopenvex%2Fgo-vex%2F@v%2Fv0.2.9.mod
	${GRYPE_GO_PROXY}/github.com/openvex/go-vex/@v/v0.2.9.zip
		-> grype-go-github.com%2Fopenvex%2Fgo-vex%2F@v%2Fv0.2.9.zip
	${GRYPE_GO_PROXY}/github.com/owenrumney/go-sarif/@v/v1.1.2-0.20231003122901-1000f5e05554.mod
		-> grype-go-github.com%2Fowenrumney%2Fgo-sarif%2F@v%2Fv1.1.2-0.20231003122901-1000f5e05554.mod
	${GRYPE_GO_PROXY}/github.com/owenrumney/go-sarif/@v/v1.1.2-0.20231003122901-1000f5e05554.zip
		-> grype-go-github.com%2Fowenrumney%2Fgo-sarif%2F@v%2Fv1.1.2-0.20231003122901-1000f5e05554.zip
	${GRYPE_GO_PROXY}/github.com/package-url/packageurl-go/@v/v0.1.7.mod
		-> grype-go-github.com%2Fpackage-url%2Fpackageurl-go%2F@v%2Fv0.1.7.mod
	${GRYPE_GO_PROXY}/github.com/package-url/packageurl-go/@v/v0.1.7.zip
		-> grype-go-github.com%2Fpackage-url%2Fpackageurl-go%2F@v%2Fv0.1.7.zip
	${GRYPE_GO_PROXY}/github.com/pandatix/go-cvss/@v/v0.6.4.mod
		-> grype-go-github.com%2Fpandatix%2Fgo-cvss%2F@v%2Fv0.6.4.mod
	${GRYPE_GO_PROXY}/github.com/pandatix/go-cvss/@v/v0.6.4.zip
		-> grype-go-github.com%2Fpandatix%2Fgo-cvss%2F@v%2Fv0.6.4.zip
	${GRYPE_GO_PROXY}/github.com/pb33f/go-yaml/@v/v0.1.0.mod
		-> grype-go-github.com%2Fpb33f%2Fgo-yaml%2F@v%2Fv0.1.0.mod
	${GRYPE_GO_PROXY}/github.com/pb33f/go-yaml/@v/v0.1.0.zip
		-> grype-go-github.com%2Fpb33f%2Fgo-yaml%2F@v%2Fv0.1.0.zip
	${GRYPE_GO_PROXY}/github.com/pb33f/ordered-map/v2/@v/v2.3.2.mod
		-> grype-go-github.com%2Fpb33f%2Fordered-map%2Fv2%2F@v%2Fv2.3.2.mod
	${GRYPE_GO_PROXY}/github.com/pb33f/ordered-map/v2/@v/v2.3.2.zip
		-> grype-go-github.com%2Fpb33f%2Fordered-map%2Fv2%2F@v%2Fv2.3.2.zip
	${GRYPE_GO_PROXY}/github.com/pborman/indent/@v/v1.2.1.mod
		-> grype-go-github.com%2Fpborman%2Findent%2F@v%2Fv1.2.1.mod
	${GRYPE_GO_PROXY}/github.com/pborman/indent/@v/v1.2.1.zip
		-> grype-go-github.com%2Fpborman%2Findent%2F@v%2Fv1.2.1.zip
	${GRYPE_GO_PROXY}/github.com/pelletier/go-toml/@v/v1.9.5.mod
		-> grype-go-github.com%2Fpelletier%2Fgo-toml%2F@v%2Fv1.9.5.mod
	${GRYPE_GO_PROXY}/github.com/pelletier/go-toml/@v/v1.9.5.zip
		-> grype-go-github.com%2Fpelletier%2Fgo-toml%2F@v%2Fv1.9.5.zip
	${GRYPE_GO_PROXY}/github.com/pelletier/go-toml/v2/@v/v2.4.3.mod
		-> grype-go-github.com%2Fpelletier%2Fgo-toml%2Fv2%2F@v%2Fv2.4.3.mod
	${GRYPE_GO_PROXY}/github.com/pelletier/go-toml/v2/@v/v2.4.3.zip
		-> grype-go-github.com%2Fpelletier%2Fgo-toml%2Fv2%2F@v%2Fv2.4.3.zip
	${GRYPE_GO_PROXY}/github.com/pierrec/lz4/v4/@v/v4.1.26.mod
		-> grype-go-github.com%2Fpierrec%2Flz4%2Fv4%2F@v%2Fv4.1.26.mod
	${GRYPE_GO_PROXY}/github.com/pierrec/lz4/v4/@v/v4.1.26.zip
		-> grype-go-github.com%2Fpierrec%2Flz4%2Fv4%2F@v%2Fv4.1.26.zip
	${GRYPE_GO_PROXY}/github.com/piprate/json-gold/@v/v0.7.0.mod
		-> grype-go-github.com%2Fpiprate%2Fjson-gold%2F@v%2Fv0.7.0.mod
	${GRYPE_GO_PROXY}/github.com/piprate/json-gold/@v/v0.7.0.zip
		-> grype-go-github.com%2Fpiprate%2Fjson-gold%2F@v%2Fv0.7.0.zip
	${GRYPE_GO_PROXY}/github.com/pjbgf/sha1cd/@v/v0.7.0.mod
		-> grype-go-github.com%2Fpjbgf%2Fsha1cd%2F@v%2Fv0.7.0.mod
	${GRYPE_GO_PROXY}/github.com/pjbgf/sha1cd/@v/v0.7.0.zip
		-> grype-go-github.com%2Fpjbgf%2Fsha1cd%2F@v%2Fv0.7.0.zip
	${GRYPE_GO_PROXY}/github.com/pkg/errors/@v/v0.9.1.mod
		-> grype-go-github.com%2Fpkg%2Ferrors%2F@v%2Fv0.9.1.mod
	${GRYPE_GO_PROXY}/github.com/pkg/errors/@v/v0.9.1.zip
		-> grype-go-github.com%2Fpkg%2Ferrors%2F@v%2Fv0.9.1.zip
	${GRYPE_GO_PROXY}/github.com/pkg/profile/@v/v1.7.0.mod
		-> grype-go-github.com%2Fpkg%2Fprofile%2F@v%2Fv1.7.0.mod
	${GRYPE_GO_PROXY}/github.com/pkg/profile/@v/v1.7.0.zip
		-> grype-go-github.com%2Fpkg%2Fprofile%2F@v%2Fv1.7.0.zip
	${GRYPE_GO_PROXY}/github.com/pkg/xattr/@v/v0.4.12.mod
		-> grype-go-github.com%2Fpkg%2Fxattr%2F@v%2Fv0.4.12.mod
	${GRYPE_GO_PROXY}/github.com/pkg/xattr/@v/v0.4.12.zip
		-> grype-go-github.com%2Fpkg%2Fxattr%2F@v%2Fv0.4.12.zip
	${GRYPE_GO_PROXY}/github.com/planetscale/vtprotobuf/@v/v0.6.1-0.20240319094008-0393e58bdf10.mod
		-> grype-go-github.com%2Fplanetscale%2Fvtprotobuf%2F@v%2Fv0.6.1-0.20240319094008-0393e58bdf10.mod
	${GRYPE_GO_PROXY}/github.com/planetscale/vtprotobuf/@v/v0.6.1-0.20240319094008-0393e58bdf10.zip
		-> grype-go-github.com%2Fplanetscale%2Fvtprotobuf%2F@v%2Fv0.6.1-0.20240319094008-0393e58bdf10.zip
	${GRYPE_GO_PROXY}/github.com/pquerna/cachecontrol/@v/v0.0.0-20180517163645-1555304b9b35.mod
		-> grype-go-github.com%2Fpquerna%2Fcachecontrol%2F@v%2Fv0.0.0-20180517163645-1555304b9b35.mod
	${GRYPE_GO_PROXY}/github.com/pquerna/cachecontrol/@v/v0.0.0-20180517163645-1555304b9b35.zip
		-> grype-go-github.com%2Fpquerna%2Fcachecontrol%2F@v%2Fv0.0.0-20180517163645-1555304b9b35.zip
	${GRYPE_GO_PROXY}/github.com/proglottis/gpgme/@v/v0.1.6.mod
		-> grype-go-github.com%2Fproglottis%2Fgpgme%2F@v%2Fv0.1.6.mod
	${GRYPE_GO_PROXY}/github.com/proglottis/gpgme/@v/v0.1.6.zip
		-> grype-go-github.com%2Fproglottis%2Fgpgme%2F@v%2Fv0.1.6.zip
	${GRYPE_GO_PROXY}/github.com/remyoudompheng/bigfft/@v/v0.0.0-20230129092748-24d4a6f8daec.mod
		-> grype-go-github.com%2Fremyoudompheng%2Fbigfft%2F@v%2Fv0.0.0-20230129092748-24d4a6f8daec.mod
	${GRYPE_GO_PROXY}/github.com/remyoudompheng/bigfft/@v/v0.0.0-20230129092748-24d4a6f8daec.zip
		-> grype-go-github.com%2Fremyoudompheng%2Fbigfft%2F@v%2Fv0.0.0-20230129092748-24d4a6f8daec.zip
	${GRYPE_GO_PROXY}/github.com/rivo/uniseg/@v/v0.4.7.mod
		-> grype-go-github.com%2Frivo%2Funiseg%2F@v%2Fv0.4.7.mod
	${GRYPE_GO_PROXY}/github.com/rivo/uniseg/@v/v0.4.7.zip
		-> grype-go-github.com%2Frivo%2Funiseg%2F@v%2Fv0.4.7.zip
	${GRYPE_GO_PROXY}/github.com/rogpeppe/go-internal/@v/v1.14.1.mod
		-> grype-go-github.com%2Frogpeppe%2Fgo-internal%2F@v%2Fv1.14.1.mod
	${GRYPE_GO_PROXY}/github.com/rogpeppe/go-internal/@v/v1.14.1.zip
		-> grype-go-github.com%2Frogpeppe%2Fgo-internal%2F@v%2Fv1.14.1.zip
	${GRYPE_GO_PROXY}/github.com/rust-secure-code/go-rustaudit/@v/v0.0.0-20250226111315-e20ec32e963c.mod
		-> grype-go-github.com%2Frust-secure-code%2Fgo-rustaudit%2F@v%2Fv0.0.0-20250226111315-e20ec32e963c.mod
	${GRYPE_GO_PROXY}/github.com/rust-secure-code/go-rustaudit/@v/v0.0.0-20250226111315-e20ec32e963c.zip
		-> grype-go-github.com%2Frust-secure-code%2Fgo-rustaudit%2F@v%2Fv0.0.0-20250226111315-e20ec32e963c.zip
	${GRYPE_GO_PROXY}/github.com/sagikazarmark/locafero/@v/v0.11.0.mod
		-> grype-go-github.com%2Fsagikazarmark%2Flocafero%2F@v%2Fv0.11.0.mod
	${GRYPE_GO_PROXY}/github.com/sagikazarmark/locafero/@v/v0.11.0.zip
		-> grype-go-github.com%2Fsagikazarmark%2Flocafero%2F@v%2Fv0.11.0.zip
	${GRYPE_GO_PROXY}/github.com/saintfish/chardet/@v/v0.0.0-20230101081208-5e3ef4b5456d.mod
		-> grype-go-github.com%2Fsaintfish%2Fchardet%2F@v%2Fv0.0.0-20230101081208-5e3ef4b5456d.mod
	${GRYPE_GO_PROXY}/github.com/saintfish/chardet/@v/v0.0.0-20230101081208-5e3ef4b5456d.zip
		-> grype-go-github.com%2Fsaintfish%2Fchardet%2F@v%2Fv0.0.0-20230101081208-5e3ef4b5456d.zip
	${GRYPE_GO_PROXY}/github.com/santhosh-tekuri/jsonschema/v6/@v/v6.0.3.mod
		-> grype-go-github.com%2Fsanthosh-tekuri%2Fjsonschema%2Fv6%2F@v%2Fv6.0.3.mod
	${GRYPE_GO_PROXY}/github.com/santhosh-tekuri/jsonschema/v6/@v/v6.0.3.zip
		-> grype-go-github.com%2Fsanthosh-tekuri%2Fjsonschema%2Fv6%2F@v%2Fv6.0.3.zip
	${GRYPE_GO_PROXY}/github.com/sassoftware/go-rpmutils/@v/v0.4.0.mod
		-> grype-go-github.com%2Fsassoftware%2Fgo-rpmutils%2F@v%2Fv0.4.0.mod
	${GRYPE_GO_PROXY}/github.com/sassoftware/go-rpmutils/@v/v0.4.0.zip
		-> grype-go-github.com%2Fsassoftware%2Fgo-rpmutils%2F@v%2Fv0.4.0.zip
	${GRYPE_GO_PROXY}/github.com/scylladb/go-set/@v/v1.0.3-0.20200225121959-cc7b2070d91e.mod
		-> grype-go-github.com%2Fscylladb%2Fgo-set%2F@v%2Fv1.0.3-0.20200225121959-cc7b2070d91e.mod
	${GRYPE_GO_PROXY}/github.com/scylladb/go-set/@v/v1.0.3-0.20200225121959-cc7b2070d91e.zip
		-> grype-go-github.com%2Fscylladb%2Fgo-set%2F@v%2Fv1.0.3-0.20200225121959-cc7b2070d91e.zip
	${GRYPE_GO_PROXY}/github.com/secure-systems-lab/go-securesystemslib/@v/v0.11.1.mod
		-> grype-go-github.com%2Fsecure-systems-lab%2Fgo-securesystemslib%2F@v%2Fv0.11.1.mod
	${GRYPE_GO_PROXY}/github.com/secure-systems-lab/go-securesystemslib/@v/v0.11.1.zip
		-> grype-go-github.com%2Fsecure-systems-lab%2Fgo-securesystemslib%2F@v%2Fv0.11.1.zip
	${GRYPE_GO_PROXY}/github.com/sergi/go-diff/@v/v1.4.5.mod
		-> grype-go-github.com%2Fsergi%2Fgo-diff%2F@v%2Fv1.4.5.mod
	${GRYPE_GO_PROXY}/github.com/sergi/go-diff/@v/v1.4.5.zip
		-> grype-go-github.com%2Fsergi%2Fgo-diff%2F@v%2Fv1.4.5.zip
	${GRYPE_GO_PROXY}/github.com/shopspring/decimal/@v/v1.6.0.mod
		-> grype-go-github.com%2Fshopspring%2Fdecimal%2F@v%2Fv1.6.0.mod
	${GRYPE_GO_PROXY}/github.com/shopspring/decimal/@v/v1.6.0.zip
		-> grype-go-github.com%2Fshopspring%2Fdecimal%2F@v%2Fv1.6.0.zip
	${GRYPE_GO_PROXY}/github.com/sigstore/fulcio/@v/v1.8.8.mod
		-> grype-go-github.com%2Fsigstore%2Ffulcio%2F@v%2Fv1.8.8.mod
	${GRYPE_GO_PROXY}/github.com/sigstore/fulcio/@v/v1.8.8.zip
		-> grype-go-github.com%2Fsigstore%2Ffulcio%2F@v%2Fv1.8.8.zip
	${GRYPE_GO_PROXY}/github.com/sigstore/protobuf-specs/@v/v0.5.2.mod
		-> grype-go-github.com%2Fsigstore%2Fprotobuf-specs%2F@v%2Fv0.5.2.mod
	${GRYPE_GO_PROXY}/github.com/sigstore/protobuf-specs/@v/v0.5.2.zip
		-> grype-go-github.com%2Fsigstore%2Fprotobuf-specs%2F@v%2Fv0.5.2.zip
	${GRYPE_GO_PROXY}/github.com/sigstore/sigstore/@v/v1.10.11.mod
		-> grype-go-github.com%2Fsigstore%2Fsigstore%2F@v%2Fv1.10.11.mod
	${GRYPE_GO_PROXY}/github.com/sigstore/sigstore/@v/v1.10.11.zip
		-> grype-go-github.com%2Fsigstore%2Fsigstore%2F@v%2Fv1.10.11.zip
	${GRYPE_GO_PROXY}/github.com/sirupsen/logrus/@v/v1.10.2.mod
		-> grype-go-github.com%2Fsirupsen%2Flogrus%2F@v%2Fv1.10.2.mod
	${GRYPE_GO_PROXY}/github.com/sirupsen/logrus/@v/v1.10.2.zip
		-> grype-go-github.com%2Fsirupsen%2Flogrus%2F@v%2Fv1.10.2.zip
	${GRYPE_GO_PROXY}/github.com/skeema/knownhosts/@v/v1.3.1.mod
		-> grype-go-github.com%2Fskeema%2Fknownhosts%2F@v%2Fv1.3.1.mod
	${GRYPE_GO_PROXY}/github.com/skeema/knownhosts/@v/v1.3.1.zip
		-> grype-go-github.com%2Fskeema%2Fknownhosts%2F@v%2Fv1.3.1.zip
	${GRYPE_GO_PROXY}/github.com/smallnest/ringbuffer/@v/v0.0.0-20241116012123-461381446e3d.mod
		-> grype-go-github.com%2Fsmallnest%2Fringbuffer%2F@v%2Fv0.0.0-20241116012123-461381446e3d.mod
	${GRYPE_GO_PROXY}/github.com/smallnest/ringbuffer/@v/v0.0.0-20241116012123-461381446e3d.zip
		-> grype-go-github.com%2Fsmallnest%2Fringbuffer%2F@v%2Fv0.0.0-20241116012123-461381446e3d.zip
	${GRYPE_GO_PROXY}/github.com/smallstep/pkcs7/@v/v0.2.1.mod
		-> grype-go-github.com%2Fsmallstep%2Fpkcs7%2F@v%2Fv0.2.1.mod
	${GRYPE_GO_PROXY}/github.com/smallstep/pkcs7/@v/v0.2.1.zip
		-> grype-go-github.com%2Fsmallstep%2Fpkcs7%2F@v%2Fv0.2.1.zip
	${GRYPE_GO_PROXY}/github.com/sorairolake/lzip-go/@v/v0.3.8.mod
		-> grype-go-github.com%2Fsorairolake%2Flzip-go%2F@v%2Fv0.3.8.mod
	${GRYPE_GO_PROXY}/github.com/sorairolake/lzip-go/@v/v0.3.8.zip
		-> grype-go-github.com%2Fsorairolake%2Flzip-go%2F@v%2Fv0.3.8.zip
	${GRYPE_GO_PROXY}/github.com/sourcegraph/conc/@v/v0.3.1-0.20240121214520-5f936abd7ae8.mod
		-> grype-go-github.com%2Fsourcegraph%2Fconc%2F@v%2Fv0.3.1-0.20240121214520-5f936abd7ae8.mod
	${GRYPE_GO_PROXY}/github.com/sourcegraph/conc/@v/v0.3.1-0.20240121214520-5f936abd7ae8.zip
		-> grype-go-github.com%2Fsourcegraph%2Fconc%2F@v%2Fv0.3.1-0.20240121214520-5f936abd7ae8.zip
	${GRYPE_GO_PROXY}/github.com/spdx/gordf/@v/v0.0.0-20250128162952-000978ccd6fb.mod
		-> grype-go-github.com%2Fspdx%2Fgordf%2F@v%2Fv0.0.0-20250128162952-000978ccd6fb.mod
	${GRYPE_GO_PROXY}/github.com/spdx/gordf/@v/v0.0.0-20250128162952-000978ccd6fb.zip
		-> grype-go-github.com%2Fspdx%2Fgordf%2F@v%2Fv0.0.0-20250128162952-000978ccd6fb.zip
	${GRYPE_GO_PROXY}/github.com/spdx/tools-golang/@v/v0.6.0-rc4.mod
		-> grype-go-github.com%2Fspdx%2Ftools-golang%2F@v%2Fv0.6.0-rc4.mod
	${GRYPE_GO_PROXY}/github.com/spdx/tools-golang/@v/v0.6.0-rc4.zip
		-> grype-go-github.com%2Fspdx%2Ftools-golang%2F@v%2Fv0.6.0-rc4.zip
	${GRYPE_GO_PROXY}/github.com/spf13/afero/@v/v1.16.1.mod
		-> grype-go-github.com%2Fspf13%2Fafero%2F@v%2Fv1.16.1.mod
	${GRYPE_GO_PROXY}/github.com/spf13/afero/@v/v1.16.1.zip
		-> grype-go-github.com%2Fspf13%2Fafero%2F@v%2Fv1.16.1.zip
	${GRYPE_GO_PROXY}/github.com/spf13/cast/@v/v1.10.0.mod
		-> grype-go-github.com%2Fspf13%2Fcast%2F@v%2Fv1.10.0.mod
	${GRYPE_GO_PROXY}/github.com/spf13/cast/@v/v1.10.0.zip
		-> grype-go-github.com%2Fspf13%2Fcast%2F@v%2Fv1.10.0.zip
	${GRYPE_GO_PROXY}/github.com/spf13/cobra/@v/v1.10.2.mod
		-> grype-go-github.com%2Fspf13%2Fcobra%2F@v%2Fv1.10.2.mod
	${GRYPE_GO_PROXY}/github.com/spf13/cobra/@v/v1.10.2.zip
		-> grype-go-github.com%2Fspf13%2Fcobra%2F@v%2Fv1.10.2.zip
	${GRYPE_GO_PROXY}/github.com/spf13/pflag/@v/v1.0.10.mod
		-> grype-go-github.com%2Fspf13%2Fpflag%2F@v%2Fv1.0.10.mod
	${GRYPE_GO_PROXY}/github.com/spf13/pflag/@v/v1.0.10.zip
		-> grype-go-github.com%2Fspf13%2Fpflag%2F@v%2Fv1.0.10.zip
	${GRYPE_GO_PROXY}/github.com/spf13/viper/@v/v1.21.0.mod
		-> grype-go-github.com%2Fspf13%2Fviper%2F@v%2Fv1.21.0.mod
	${GRYPE_GO_PROXY}/github.com/spf13/viper/@v/v1.21.0.zip
		-> grype-go-github.com%2Fspf13%2Fviper%2F@v%2Fv1.21.0.zip
	${GRYPE_GO_PROXY}/github.com/spiffe/go-spiffe/v2/@v/v2.8.1.mod
		-> grype-go-github.com%2Fspiffe%2Fgo-spiffe%2Fv2%2F@v%2Fv2.8.1.mod
	${GRYPE_GO_PROXY}/github.com/spiffe/go-spiffe/v2/@v/v2.8.1.zip
		-> grype-go-github.com%2Fspiffe%2Fgo-spiffe%2Fv2%2F@v%2Fv2.8.1.zip
	${GRYPE_GO_PROXY}/github.com/stefanberger/go-pkcs11uri/@v/v0.0.0-20230803200340-78284954bff6.mod
		-> grype-go-github.com%2Fstefanberger%2Fgo-pkcs11uri%2F@v%2Fv0.0.0-20230803200340-78284954bff6.mod
	${GRYPE_GO_PROXY}/github.com/stefanberger/go-pkcs11uri/@v/v0.0.0-20230803200340-78284954bff6.zip
		-> grype-go-github.com%2Fstefanberger%2Fgo-pkcs11uri%2F@v%2Fv0.0.0-20230803200340-78284954bff6.zip
	${GRYPE_GO_PROXY}/github.com/stretchr/objx/@v/v0.5.3.mod
		-> grype-go-github.com%2Fstretchr%2Fobjx%2F@v%2Fv0.5.3.mod
	${GRYPE_GO_PROXY}/github.com/stretchr/objx/@v/v0.5.3.zip
		-> grype-go-github.com%2Fstretchr%2Fobjx%2F@v%2Fv0.5.3.zip
	${GRYPE_GO_PROXY}/github.com/stretchr/testify/@v/v1.12.1.mod
		-> grype-go-github.com%2Fstretchr%2Ftestify%2F@v%2Fv1.12.1.mod
	${GRYPE_GO_PROXY}/github.com/stretchr/testify/@v/v1.12.1.zip
		-> grype-go-github.com%2Fstretchr%2Ftestify%2F@v%2Fv1.12.1.zip
	${GRYPE_GO_PROXY}/github.com/subosito/gotenv/@v/v1.6.0.mod
		-> grype-go-github.com%2Fsubosito%2Fgotenv%2F@v%2Fv1.6.0.mod
	${GRYPE_GO_PROXY}/github.com/subosito/gotenv/@v/v1.6.0.zip
		-> grype-go-github.com%2Fsubosito%2Fgotenv%2F@v%2Fv1.6.0.zip
	${GRYPE_GO_PROXY}/github.com/sylabs/sif/v2/@v/v2.24.2.mod
		-> grype-go-github.com%2Fsylabs%2Fsif%2Fv2%2F@v%2Fv2.24.2.mod
	${GRYPE_GO_PROXY}/github.com/sylabs/sif/v2/@v/v2.24.2.zip
		-> grype-go-github.com%2Fsylabs%2Fsif%2Fv2%2F@v%2Fv2.24.2.zip
	${GRYPE_GO_PROXY}/github.com/sylabs/squashfs/@v/v1.0.6.mod
		-> grype-go-github.com%2Fsylabs%2Fsquashfs%2F@v%2Fv1.0.6.mod
	${GRYPE_GO_PROXY}/github.com/sylabs/squashfs/@v/v1.0.6.zip
		-> grype-go-github.com%2Fsylabs%2Fsquashfs%2F@v%2Fv1.0.6.zip
	${GRYPE_GO_PROXY}/github.com/tailscale/hujson/@v/v0.0.0-20260302212456-ecc657c15afd.mod
		-> grype-go-github.com%2Ftailscale%2Fhujson%2F@v%2Fv0.0.0-20260302212456-ecc657c15afd.mod
	${GRYPE_GO_PROXY}/github.com/tailscale/hujson/@v/v0.0.0-20260302212456-ecc657c15afd.zip
		-> grype-go-github.com%2Ftailscale%2Fhujson%2F@v%2Fv0.0.0-20260302212456-ecc657c15afd.zip
	${GRYPE_GO_PROXY}/github.com/tchap/go-patricia/v2/@v/v2.3.3.mod
		-> grype-go-github.com%2Ftchap%2Fgo-patricia%2Fv2%2F@v%2Fv2.3.3.mod
	${GRYPE_GO_PROXY}/github.com/tchap/go-patricia/v2/@v/v2.3.3.zip
		-> grype-go-github.com%2Ftchap%2Fgo-patricia%2Fv2%2F@v%2Fv2.3.3.zip
	${GRYPE_GO_PROXY}/github.com/therootcompany/xz/@v/v1.0.1.mod
		-> grype-go-github.com%2Ftherootcompany%2Fxz%2F@v%2Fv1.0.1.mod
	${GRYPE_GO_PROXY}/github.com/therootcompany/xz/@v/v1.0.1.zip
		-> grype-go-github.com%2Ftherootcompany%2Fxz%2F@v%2Fv1.0.1.zip
	${GRYPE_GO_PROXY}/github.com/tidwall/gjson/@v/v1.19.0.mod
		-> grype-go-github.com%2Ftidwall%2Fgjson%2F@v%2Fv1.19.0.mod
	${GRYPE_GO_PROXY}/github.com/tidwall/gjson/@v/v1.19.0.zip
		-> grype-go-github.com%2Ftidwall%2Fgjson%2F@v%2Fv1.19.0.zip
	${GRYPE_GO_PROXY}/github.com/tidwall/match/@v/v1.1.1.mod
		-> grype-go-github.com%2Ftidwall%2Fmatch%2F@v%2Fv1.1.1.mod
	${GRYPE_GO_PROXY}/github.com/tidwall/match/@v/v1.1.1.zip
		-> grype-go-github.com%2Ftidwall%2Fmatch%2F@v%2Fv1.1.1.zip
	${GRYPE_GO_PROXY}/github.com/tidwall/pretty/@v/v1.2.1.mod
		-> grype-go-github.com%2Ftidwall%2Fpretty%2F@v%2Fv1.2.1.mod
	${GRYPE_GO_PROXY}/github.com/tidwall/pretty/@v/v1.2.1.zip
		-> grype-go-github.com%2Ftidwall%2Fpretty%2F@v%2Fv1.2.1.zip
	${GRYPE_GO_PROXY}/github.com/tidwall/sjson/@v/v1.2.5.mod
		-> grype-go-github.com%2Ftidwall%2Fsjson%2F@v%2Fv1.2.5.mod
	${GRYPE_GO_PROXY}/github.com/tidwall/sjson/@v/v1.2.5.zip
		-> grype-go-github.com%2Ftidwall%2Fsjson%2F@v%2Fv1.2.5.zip
	${GRYPE_GO_PROXY}/github.com/ulikunitz/xz/@v/v0.5.18.mod
		-> grype-go-github.com%2Fulikunitz%2Fxz%2F@v%2Fv0.5.18.mod
	${GRYPE_GO_PROXY}/github.com/ulikunitz/xz/@v/v0.5.18.zip
		-> grype-go-github.com%2Fulikunitz%2Fxz%2F@v%2Fv0.5.18.zip
	${GRYPE_GO_PROXY}/github.com/umisama/go-cpe/@v/v0.0.0-20190323060751-cdd6c3c28a23.mod
		-> grype-go-github.com%2Fumisama%2Fgo-cpe%2F@v%2Fv0.0.0-20190323060751-cdd6c3c28a23.mod
	${GRYPE_GO_PROXY}/github.com/umisama/go-cpe/@v/v0.0.0-20190323060751-cdd6c3c28a23.zip
		-> grype-go-github.com%2Fumisama%2Fgo-cpe%2F@v%2Fv0.0.0-20190323060751-cdd6c3c28a23.zip
	${GRYPE_GO_PROXY}/github.com/varlink/go/@v/v0.4.1-0.20261015173642-c935be0c53f7.mod
		-> grype-go-github.com%2Fvarlink%2Fgo%2F@v%2Fv0.4.1-0.20261015173642-c935be0c53f7.mod
	${GRYPE_GO_PROXY}/github.com/varlink/go/@v/v0.4.1-0.20261015173642-c935be0c53f7.zip
		-> grype-go-github.com%2Fvarlink%2Fgo%2F@v%2Fv0.4.1-0.20261015173642-c935be0c53f7.zip
	${GRYPE_GO_PROXY}/github.com/vbatts/go-mtree/@v/v0.7.0.mod
		-> grype-go-github.com%2Fvbatts%2Fgo-mtree%2F@v%2Fv0.7.0.mod
	${GRYPE_GO_PROXY}/github.com/vbatts/go-mtree/@v/v0.7.0.zip
		-> grype-go-github.com%2Fvbatts%2Fgo-mtree%2F@v%2Fv0.7.0.zip
	${GRYPE_GO_PROXY}/github.com/vbatts/tar-split/@v/v0.12.3.mod
		-> grype-go-github.com%2Fvbatts%2Ftar-split%2F@v%2Fv0.12.3.mod
	${GRYPE_GO_PROXY}/github.com/vbatts/tar-split/@v/v0.12.3.zip
		-> grype-go-github.com%2Fvbatts%2Ftar-split%2F@v%2Fv0.12.3.zip
	${GRYPE_GO_PROXY}/github.com/vbauerster/cupwriter/@v/v0.0.5.mod
		-> grype-go-github.com%2Fvbauerster%2Fcupwriter%2F@v%2Fv0.0.5.mod
	${GRYPE_GO_PROXY}/github.com/vbauerster/cupwriter/@v/v0.0.5.zip
		-> grype-go-github.com%2Fvbauerster%2Fcupwriter%2F@v%2Fv0.0.5.zip
	${GRYPE_GO_PROXY}/github.com/vbauerster/mpb/v8/@v/v8.16.2.mod
		-> grype-go-github.com%2Fvbauerster%2Fmpb%2Fv8%2F@v%2Fv8.16.2.mod
	${GRYPE_GO_PROXY}/github.com/vbauerster/mpb/v8/@v/v8.16.2.zip
		-> grype-go-github.com%2Fvbauerster%2Fmpb%2Fv8%2F@v%2Fv8.16.2.zip
	${GRYPE_GO_PROXY}/github.com/vifraa/gopom/@v/v1.0.0.mod
		-> grype-go-github.com%2Fvifraa%2Fgopom%2F@v%2Fv1.0.0.mod
	${GRYPE_GO_PROXY}/github.com/vifraa/gopom/@v/v1.0.0.zip
		-> grype-go-github.com%2Fvifraa%2Fgopom%2F@v%2Fv1.0.0.zip
	${GRYPE_GO_PROXY}/github.com/wagoodman/go-partybus/@v/v0.0.0-20230516145632-8ccac152c651.mod
		-> grype-go-github.com%2Fwagoodman%2Fgo-partybus%2F@v%2Fv0.0.0-20230516145632-8ccac152c651.mod
	${GRYPE_GO_PROXY}/github.com/wagoodman/go-partybus/@v/v0.0.0-20230516145632-8ccac152c651.zip
		-> grype-go-github.com%2Fwagoodman%2Fgo-partybus%2F@v%2Fv0.0.0-20230516145632-8ccac152c651.zip
	${GRYPE_GO_PROXY}/github.com/wagoodman/go-presenter/@v/v0.0.0-20211015174752-f9c01afc824b.mod
		-> grype-go-github.com%2Fwagoodman%2Fgo-presenter%2F@v%2Fv0.0.0-20211015174752-f9c01afc824b.mod
	${GRYPE_GO_PROXY}/github.com/wagoodman/go-presenter/@v/v0.0.0-20211015174752-f9c01afc824b.zip
		-> grype-go-github.com%2Fwagoodman%2Fgo-presenter%2F@v%2Fv0.0.0-20211015174752-f9c01afc824b.zip
	${GRYPE_GO_PROXY}/github.com/wagoodman/go-progress/@v/v0.0.0-20260303201901-10176f79b2c0.mod
		-> grype-go-github.com%2Fwagoodman%2Fgo-progress%2F@v%2Fv0.0.0-20260303201901-10176f79b2c0.mod
	${GRYPE_GO_PROXY}/github.com/wagoodman/go-progress/@v/v0.0.0-20260303201901-10176f79b2c0.zip
		-> grype-go-github.com%2Fwagoodman%2Fgo-progress%2F@v%2Fv0.0.0-20260303201901-10176f79b2c0.zip
	${GRYPE_GO_PROXY}/github.com/xanzy/ssh-agent/@v/v0.3.3.mod
		-> grype-go-github.com%2Fxanzy%2Fssh-agent%2F@v%2Fv0.3.3.mod
	${GRYPE_GO_PROXY}/github.com/xanzy/ssh-agent/@v/v0.3.3.zip
		-> grype-go-github.com%2Fxanzy%2Fssh-agent%2F@v%2Fv0.3.3.zip
	${GRYPE_GO_PROXY}/github.com/xi2/xz/@v/v0.0.0-20171230120015-48954b6210f8.mod
		-> grype-go-github.com%2Fxi2%2Fxz%2F@v%2Fv0.0.0-20171230120015-48954b6210f8.mod
	${GRYPE_GO_PROXY}/github.com/xi2/xz/@v/v0.0.0-20171230120015-48954b6210f8.zip
		-> grype-go-github.com%2Fxi2%2Fxz%2F@v%2Fv0.0.0-20171230120015-48954b6210f8.zip
	${GRYPE_GO_PROXY}/github.com/xo/terminfo/@v/v0.0.0-20220910002029-abceb7e1c41e.mod
		-> grype-go-github.com%2Fxo%2Fterminfo%2F@v%2Fv0.0.0-20220910002029-abceb7e1c41e.mod
	${GRYPE_GO_PROXY}/github.com/xo/terminfo/@v/v0.0.0-20220910002029-abceb7e1c41e.zip
		-> grype-go-github.com%2Fxo%2Fterminfo%2F@v%2Fv0.0.0-20220910002029-abceb7e1c41e.zip
	${GRYPE_GO_PROXY}/github.com/youmark/pkcs8/@v/v0.0.0-20240726163527-a2c0da244d78.mod
		-> grype-go-github.com%2Fyoumark%2Fpkcs8%2F@v%2Fv0.0.0-20240726163527-a2c0da244d78.mod
	${GRYPE_GO_PROXY}/github.com/youmark/pkcs8/@v/v0.0.0-20240726163527-a2c0da244d78.zip
		-> grype-go-github.com%2Fyoumark%2Fpkcs8%2F@v%2Fv0.0.0-20240726163527-a2c0da244d78.zip
	${GRYPE_GO_PROXY}/github.com/zclconf/go-cty/@v/v1.19.0.mod
		-> grype-go-github.com%2Fzclconf%2Fgo-cty%2F@v%2Fv1.19.0.mod
	${GRYPE_GO_PROXY}/github.com/zclconf/go-cty/@v/v1.19.0.zip
		-> grype-go-github.com%2Fzclconf%2Fgo-cty%2F@v%2Fv1.19.0.zip
	${GRYPE_GO_PROXY}/github.com/zyedidia/generic/@v/v1.2.2-0.20230320175451-4410d2372cb1.mod
		-> grype-go-github.com%2Fzyedidia%2Fgeneric%2F@v%2Fv1.2.2-0.20230320175451-4410d2372cb1.mod
	${GRYPE_GO_PROXY}/github.com/zyedidia/generic/@v/v1.2.2-0.20230320175451-4410d2372cb1.zip
		-> grype-go-github.com%2Fzyedidia%2Fgeneric%2F@v%2Fv1.2.2-0.20230320175451-4410d2372cb1.zip
	${GRYPE_GO_PROXY}/go.etcd.io/bbolt/@v/v1.5.0.mod
		-> grype-go-go.etcd.io%2Fbbolt%2F@v%2Fv1.5.0.mod
	${GRYPE_GO_PROXY}/go.etcd.io/bbolt/@v/v1.5.0.zip
		-> grype-go-go.etcd.io%2Fbbolt%2F@v%2Fv1.5.0.zip
	${GRYPE_GO_PROXY}/go.opentelemetry.io/auto/sdk/@v/v1.2.1.mod
		-> grype-go-go.opentelemetry.io%2Fauto%2Fsdk%2F@v%2Fv1.2.1.mod
	${GRYPE_GO_PROXY}/go.opentelemetry.io/auto/sdk/@v/v1.2.1.zip
		-> grype-go-go.opentelemetry.io%2Fauto%2Fsdk%2F@v%2Fv1.2.1.zip
	${GRYPE_GO_PROXY}/go.opentelemetry.io/contrib/detectors/gcp/@v/v1.45.0.mod
		-> grype-go-go.opentelemetry.io%2Fcontrib%2Fdetectors%2Fgcp%2F@v%2Fv1.45.0.mod
	${GRYPE_GO_PROXY}/go.opentelemetry.io/contrib/detectors/gcp/@v/v1.45.0.zip
		-> grype-go-go.opentelemetry.io%2Fcontrib%2Fdetectors%2Fgcp%2F@v%2Fv1.45.0.zip
	${GRYPE_GO_PROXY}/go.opentelemetry.io/contrib/instrumentation/google.golang.org/grpc/otelgrpc/@v/v0.72.0.mod
		-> grype-go-go.opentelemetry.io%2Fcontrib%2Finstrumentation%2Fgoogle.golang.org%2Fgrpc%2Fotelgrpc%2F@v%2Fv0.72.0.mod
	${GRYPE_GO_PROXY}/go.opentelemetry.io/contrib/instrumentation/google.golang.org/grpc/otelgrpc/@v/v0.72.0.zip
		-> grype-go-go.opentelemetry.io%2Fcontrib%2Finstrumentation%2Fgoogle.golang.org%2Fgrpc%2Fotelgrpc%2F@v%2Fv0.72.0.zip
	${GRYPE_GO_PROXY}/go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp/@v/v0.72.0.mod
		-> grype-go-go.opentelemetry.io%2Fcontrib%2Finstrumentation%2Fnet%2Fhttp%2Fotelhttp%2F@v%2Fv0.72.0.mod
	${GRYPE_GO_PROXY}/go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp/@v/v0.72.0.zip
		-> grype-go-go.opentelemetry.io%2Fcontrib%2Finstrumentation%2Fnet%2Fhttp%2Fotelhttp%2F@v%2Fv0.72.0.zip
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/@v/v1.47.0.mod
		-> grype-go-go.opentelemetry.io%2Fotel%2F@v%2Fv1.47.0.mod
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/@v/v1.47.0.zip
		-> grype-go-go.opentelemetry.io%2Fotel%2F@v%2Fv1.47.0.zip
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/log/@v/v1.47.0.mod
		-> grype-go-go.opentelemetry.io%2Fotel%2Flog%2F@v%2Fv1.47.0.mod
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/log/@v/v1.47.0.zip
		-> grype-go-go.opentelemetry.io%2Fotel%2Flog%2F@v%2Fv1.47.0.zip
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/metric/@v/v1.47.0.mod
		-> grype-go-go.opentelemetry.io%2Fotel%2Fmetric%2F@v%2Fv1.47.0.mod
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/metric/@v/v1.47.0.zip
		-> grype-go-go.opentelemetry.io%2Fotel%2Fmetric%2F@v%2Fv1.47.0.zip
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/sdk/@v/v1.47.0.mod
		-> grype-go-go.opentelemetry.io%2Fotel%2Fsdk%2F@v%2Fv1.47.0.mod
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/sdk/@v/v1.47.0.zip
		-> grype-go-go.opentelemetry.io%2Fotel%2Fsdk%2F@v%2Fv1.47.0.zip
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/sdk/metric/@v/v1.47.0.mod
		-> grype-go-go.opentelemetry.io%2Fotel%2Fsdk%2Fmetric%2F@v%2Fv1.47.0.mod
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/sdk/metric/@v/v1.47.0.zip
		-> grype-go-go.opentelemetry.io%2Fotel%2Fsdk%2Fmetric%2F@v%2Fv1.47.0.zip
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/trace/@v/v1.47.0.mod
		-> grype-go-go.opentelemetry.io%2Fotel%2Ftrace%2F@v%2Fv1.47.0.mod
	${GRYPE_GO_PROXY}/go.opentelemetry.io/otel/trace/@v/v1.47.0.zip
		-> grype-go-go.opentelemetry.io%2Fotel%2Ftrace%2F@v%2Fv1.47.0.zip
	${GRYPE_GO_PROXY}/go.podman.io/image/v5/@v/v5.42.1.mod
		-> grype-go-go.podman.io%2Fimage%2Fv5%2F@v%2Fv5.42.1.mod
	${GRYPE_GO_PROXY}/go.podman.io/image/v5/@v/v5.42.1.zip
		-> grype-go-go.podman.io%2Fimage%2Fv5%2F@v%2Fv5.42.1.zip
	${GRYPE_GO_PROXY}/go.podman.io/storage/@v/v1.65.1.mod
		-> grype-go-go.podman.io%2Fstorage%2F@v%2Fv1.65.1.mod
	${GRYPE_GO_PROXY}/go.podman.io/storage/@v/v1.65.1.zip
		-> grype-go-go.podman.io%2Fstorage%2F@v%2Fv1.65.1.zip
	${GRYPE_GO_PROXY}/go.yaml.in/yaml/v3/@v/v3.0.6.mod
		-> grype-go-go.yaml.in%2Fyaml%2Fv3%2F@v%2Fv3.0.6.mod
	${GRYPE_GO_PROXY}/go.yaml.in/yaml/v3/@v/v3.0.6.zip
		-> grype-go-go.yaml.in%2Fyaml%2Fv3%2F@v%2Fv3.0.6.zip
	${GRYPE_GO_PROXY}/go4.org/@v/v0.0.0-20230225012048-214862532bf5.mod
		-> grype-go-go4.org%2F@v%2Fv0.0.0-20230225012048-214862532bf5.mod
	${GRYPE_GO_PROXY}/go4.org/@v/v0.0.0-20230225012048-214862532bf5.zip
		-> grype-go-go4.org%2F@v%2Fv0.0.0-20230225012048-214862532bf5.zip
	${GRYPE_GO_PROXY}/golang.org/x/crypto/@v/v0.59.0.mod
		-> grype-go-golang.org%2Fx%2Fcrypto%2F@v%2Fv0.59.0.mod
	${GRYPE_GO_PROXY}/golang.org/x/crypto/@v/v0.59.0.zip
		-> grype-go-golang.org%2Fx%2Fcrypto%2F@v%2Fv0.59.0.zip
	${GRYPE_GO_PROXY}/golang.org/x/exp/@v/v0.0.0-20260410095643-746e56fc9e2f.mod
		-> grype-go-golang.org%2Fx%2Fexp%2F@v%2Fv0.0.0-20260410095643-746e56fc9e2f.mod
	${GRYPE_GO_PROXY}/golang.org/x/exp/@v/v0.0.0-20260410095643-746e56fc9e2f.zip
		-> grype-go-golang.org%2Fx%2Fexp%2F@v%2Fv0.0.0-20260410095643-746e56fc9e2f.zip
	${GRYPE_GO_PROXY}/golang.org/x/mod/@v/v0.43.0.mod
		-> grype-go-golang.org%2Fx%2Fmod%2F@v%2Fv0.43.0.mod
	${GRYPE_GO_PROXY}/golang.org/x/mod/@v/v0.43.0.zip
		-> grype-go-golang.org%2Fx%2Fmod%2F@v%2Fv0.43.0.zip
	${GRYPE_GO_PROXY}/golang.org/x/net/@v/v0.63.0.mod
		-> grype-go-golang.org%2Fx%2Fnet%2F@v%2Fv0.63.0.mod
	${GRYPE_GO_PROXY}/golang.org/x/net/@v/v0.63.0.zip
		-> grype-go-golang.org%2Fx%2Fnet%2F@v%2Fv0.63.0.zip
	${GRYPE_GO_PROXY}/golang.org/x/oauth2/@v/v0.37.0.mod
		-> grype-go-golang.org%2Fx%2Foauth2%2F@v%2Fv0.37.0.mod
	${GRYPE_GO_PROXY}/golang.org/x/oauth2/@v/v0.37.0.zip
		-> grype-go-golang.org%2Fx%2Foauth2%2F@v%2Fv0.37.0.zip
	${GRYPE_GO_PROXY}/golang.org/x/sync/@v/v0.25.0.mod
		-> grype-go-golang.org%2Fx%2Fsync%2F@v%2Fv0.25.0.mod
	${GRYPE_GO_PROXY}/golang.org/x/sync/@v/v0.25.0.zip
		-> grype-go-golang.org%2Fx%2Fsync%2F@v%2Fv0.25.0.zip
	${GRYPE_GO_PROXY}/golang.org/x/sys/@v/v0.50.0.mod
		-> grype-go-golang.org%2Fx%2Fsys%2F@v%2Fv0.50.0.mod
	${GRYPE_GO_PROXY}/golang.org/x/sys/@v/v0.50.0.zip
		-> grype-go-golang.org%2Fx%2Fsys%2F@v%2Fv0.50.0.zip
	${GRYPE_GO_PROXY}/golang.org/x/term/@v/v0.48.0.mod
		-> grype-go-golang.org%2Fx%2Fterm%2F@v%2Fv0.48.0.mod
	${GRYPE_GO_PROXY}/golang.org/x/term/@v/v0.48.0.zip
		-> grype-go-golang.org%2Fx%2Fterm%2F@v%2Fv0.48.0.zip
	${GRYPE_GO_PROXY}/golang.org/x/text/@v/v0.44.0.mod
		-> grype-go-golang.org%2Fx%2Ftext%2F@v%2Fv0.44.0.mod
	${GRYPE_GO_PROXY}/golang.org/x/text/@v/v0.44.0.zip
		-> grype-go-golang.org%2Fx%2Ftext%2F@v%2Fv0.44.0.zip
	${GRYPE_GO_PROXY}/golang.org/x/time/@v/v0.16.0.mod
		-> grype-go-golang.org%2Fx%2Ftime%2F@v%2Fv0.16.0.mod
	${GRYPE_GO_PROXY}/golang.org/x/time/@v/v0.16.0.zip
		-> grype-go-golang.org%2Fx%2Ftime%2F@v%2Fv0.16.0.zip
	${GRYPE_GO_PROXY}/golang.org/x/tools/@v/v0.53.0.mod
		-> grype-go-golang.org%2Fx%2Ftools%2F@v%2Fv0.53.0.mod
	${GRYPE_GO_PROXY}/golang.org/x/tools/@v/v0.53.0.zip
		-> grype-go-golang.org%2Fx%2Ftools%2F@v%2Fv0.53.0.zip
	${GRYPE_GO_PROXY}/golang.org/x/xerrors/@v/v0.0.0-20240903120638-7835f813f4da.mod
		-> grype-go-golang.org%2Fx%2Fxerrors%2F@v%2Fv0.0.0-20240903120638-7835f813f4da.mod
	${GRYPE_GO_PROXY}/golang.org/x/xerrors/@v/v0.0.0-20240903120638-7835f813f4da.zip
		-> grype-go-golang.org%2Fx%2Fxerrors%2F@v%2Fv0.0.0-20240903120638-7835f813f4da.zip
	${GRYPE_GO_PROXY}/gonum.org/v1/gonum/@v/v0.17.0.mod
		-> grype-go-gonum.org%2Fv1%2Fgonum%2F@v%2Fv0.17.0.mod
	${GRYPE_GO_PROXY}/gonum.org/v1/gonum/@v/v0.17.0.zip
		-> grype-go-gonum.org%2Fv1%2Fgonum%2F@v%2Fv0.17.0.zip
	${GRYPE_GO_PROXY}/google.golang.org/api/@v/v0.299.0.mod
		-> grype-go-google.golang.org%2Fapi%2F@v%2Fv0.299.0.mod
	${GRYPE_GO_PROXY}/google.golang.org/api/@v/v0.299.0.zip
		-> grype-go-google.golang.org%2Fapi%2F@v%2Fv0.299.0.zip
	${GRYPE_GO_PROXY}/google.golang.org/genproto/@v/v0.0.0-20260715232425-e75dac1f907d.mod
		-> grype-go-google.golang.org%2Fgenproto%2F@v%2Fv0.0.0-20260715232425-e75dac1f907d.mod
	${GRYPE_GO_PROXY}/google.golang.org/genproto/@v/v0.0.0-20260715232425-e75dac1f907d.zip
		-> grype-go-google.golang.org%2Fgenproto%2F@v%2Fv0.0.0-20260715232425-e75dac1f907d.zip
	${GRYPE_GO_PROXY}/google.golang.org/genproto/googleapis/api/@v/v0.0.0-20260928230214-8a89bd6388cc.mod
		-> grype-go-google.golang.org%2Fgenproto%2Fgoogleapis%2Fapi%2F@v%2Fv0.0.0-20260928230214-8a89bd6388cc.mod
	${GRYPE_GO_PROXY}/google.golang.org/genproto/googleapis/api/@v/v0.0.0-20260928230214-8a89bd6388cc.zip
		-> grype-go-google.golang.org%2Fgenproto%2Fgoogleapis%2Fapi%2F@v%2Fv0.0.0-20260928230214-8a89bd6388cc.zip
	${GRYPE_GO_PROXY}/google.golang.org/genproto/googleapis/rpc/@v/v0.0.0-20260928230214-8a89bd6388cc.mod
		-> grype-go-google.golang.org%2Fgenproto%2Fgoogleapis%2Frpc%2F@v%2Fv0.0.0-20260928230214-8a89bd6388cc.mod
	${GRYPE_GO_PROXY}/google.golang.org/genproto/googleapis/rpc/@v/v0.0.0-20260928230214-8a89bd6388cc.zip
		-> grype-go-google.golang.org%2Fgenproto%2Fgoogleapis%2Frpc%2F@v%2Fv0.0.0-20260928230214-8a89bd6388cc.zip
	${GRYPE_GO_PROXY}/google.golang.org/grpc/@v/v1.85.0.mod
		-> grype-go-google.golang.org%2Fgrpc%2F@v%2Fv1.85.0.mod
	${GRYPE_GO_PROXY}/google.golang.org/grpc/@v/v1.85.0.zip
		-> grype-go-google.golang.org%2Fgrpc%2F@v%2Fv1.85.0.zip
	${GRYPE_GO_PROXY}/google.golang.org/protobuf/@v/v1.36.12.mod
		-> grype-go-google.golang.org%2Fprotobuf%2F@v%2Fv1.36.12.mod
	${GRYPE_GO_PROXY}/google.golang.org/protobuf/@v/v1.36.12.zip
		-> grype-go-google.golang.org%2Fprotobuf%2F@v%2Fv1.36.12.zip
	${GRYPE_GO_PROXY}/gopkg.in/warnings.v0/@v/v0.1.2.mod
		-> grype-go-gopkg.in%2Fwarnings.v0%2F@v%2Fv0.1.2.mod
	${GRYPE_GO_PROXY}/gopkg.in/warnings.v0/@v/v0.1.2.zip
		-> grype-go-gopkg.in%2Fwarnings.v0%2F@v%2Fv0.1.2.zip
	${GRYPE_GO_PROXY}/gopkg.in/yaml.v3/@v/v3.0.1.mod
		-> grype-go-gopkg.in%2Fyaml.v3%2F@v%2Fv3.0.1.mod
	${GRYPE_GO_PROXY}/gopkg.in/yaml.v3/@v/v3.0.1.zip
		-> grype-go-gopkg.in%2Fyaml.v3%2F@v%2Fv3.0.1.zip
	${GRYPE_GO_PROXY}/gorm.io/gorm/@v/v1.31.2.mod
		-> grype-go-gorm.io%2Fgorm%2F@v%2Fv1.31.2.mod
	${GRYPE_GO_PROXY}/gorm.io/gorm/@v/v1.31.2.zip
		-> grype-go-gorm.io%2Fgorm%2F@v%2Fv1.31.2.zip
	${GRYPE_GO_PROXY}/howett.net/plist/@v/v1.0.1.mod
		-> grype-go-howett.net%2Fplist%2F@v%2Fv1.0.1.mod
	${GRYPE_GO_PROXY}/howett.net/plist/@v/v1.0.1.zip
		-> grype-go-howett.net%2Fplist%2F@v%2Fv1.0.1.zip
	${GRYPE_GO_PROXY}/modernc.org/libc/@v/v1.80.1.mod
		-> grype-go-modernc.org%2Flibc%2F@v%2Fv1.80.1.mod
	${GRYPE_GO_PROXY}/modernc.org/libc/@v/v1.80.1.zip
		-> grype-go-modernc.org%2Flibc%2F@v%2Fv1.80.1.zip
	${GRYPE_GO_PROXY}/modernc.org/mathutil/@v/v1.7.1.mod
		-> grype-go-modernc.org%2Fmathutil%2F@v%2Fv1.7.1.mod
	${GRYPE_GO_PROXY}/modernc.org/mathutil/@v/v1.7.1.zip
		-> grype-go-modernc.org%2Fmathutil%2F@v%2Fv1.7.1.zip
	${GRYPE_GO_PROXY}/modernc.org/memory/@v/v1.12.1.mod
		-> grype-go-modernc.org%2Fmemory%2F@v%2Fv1.12.1.mod
	${GRYPE_GO_PROXY}/modernc.org/memory/@v/v1.12.1.zip
		-> grype-go-modernc.org%2Fmemory%2F@v%2Fv1.12.1.zip
	${GRYPE_GO_PROXY}/modernc.org/sqlite/@v/v1.64.0.mod
		-> grype-go-modernc.org%2Fsqlite%2F@v%2Fv1.64.0.mod
	${GRYPE_GO_PROXY}/modernc.org/sqlite/@v/v1.64.0.zip
		-> grype-go-modernc.org%2Fsqlite%2F@v%2Fv1.64.0.zip
"
S="${WORKDIR}/grype-${GRYPE_COMMIT}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="amd64"
# Upstream integration tests require network access and external services.
RESTRICT="mirror test"
RDEPEND="app-misc/ca-certificates"
BDEPEND=">=dev-lang/go-1.26.10"

src_unpack() {
	local distfile path version
	for distfile in ${A}; do
		case ${distfile} in
			grype-go-*)
				path=${distfile#grype-go-}
				path=${path//%2F/\/}
				mkdir -p "${T}/go-proxy/${path%/*}" || die
				ln -s "${DISTDIR}/${distfile}" "${T}/go-proxy/${path}" || die
				if [[ ${path} == *.mod ]]; then
					version=${path##*/}
					printf '{"Version":"%s"}\n' "${version%.mod}" > "${T}/go-proxy/${path%.mod}.info" || die
				fi
				;;
			*) unpack "${distfile}" ;;
		esac
	done
	go-env_set_compile_environment
}

src_prepare() {
	default
	GOTOOLCHAIN=local GOWORK=off GONOPROXY=none GOPROXY="file://${T}/go-proxy" GOSUMDB=off ego mod vendor
}

src_compile() {
	CGO_ENABLED=0 GOTOOLCHAIN=local GOPROXY=off ego build -mod=vendor -trimpath \
		-ldflags "-X=main.version=${PV} -X=main.gitCommit=${GRYPE_COMMIT} -X=main.gitDescription=v${PV}" \
		-o "${T}/grype" ./cmd/grype
}

src_install() {
	dobin "${T}/grype"
	dodoc README.md
}
# Generator-identity: 9905e86a7694e24b33c63dc28a4621c95b5d74da2b0978f9dda2fe1df4a58f41
