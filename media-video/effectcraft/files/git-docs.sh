# Lizenztexte der festgepinnten Git-Quellen.
docinto git-dependencies # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/cpal-46a1628163deed5c3304e042897cf061df6e6ab1/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "46a1628163deed5c3304e042897cf061df6e6ab1-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/cpal-46a1628163deed5c3304e042897cf061df6e6ab1" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/craft-ai-integrations-d94a3593adcff504eaaad9e5aee4c84fd2f07a72/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "d94a3593adcff504eaaad9e5aee4c84fd2f07a72-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/craft-ai-integrations-d94a3593adcff504eaaad9e5aee4c84fd2f07a72" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/craft-libs-a754ce614e68eaa6f767c8ede383085666f89264/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "a754ce614e68eaa6f767c8ede383085666f89264-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/craft-libs-a754ce614e68eaa6f767c8ede383085666f89264" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/egui-dab3e05b3ee4636814834c5d846e12ebcf133dc6/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "dab3e05b3ee4636814834c5d846e12ebcf133dc6-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/egui-dab3e05b3ee4636814834c5d846e12ebcf133dc6" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/filmcraft-0b5bcb0c69209a7e224a3752d76fe932ae82191e/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "0b5bcb0c69209a7e224a3752d76fe932ae82191e-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/filmcraft-0b5bcb0c69209a7e224a3752d76fe932ae82191e" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/winit-60d49bec0ab21a0f085dd0f89587771d42fdeda4/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "60d49bec0ab21a0f085dd0f89587771d42fdeda4-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/winit-60d49bec0ab21a0f085dd0f89587771d42fdeda4" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
