# Lizenztexte der festgepinnten Git-Quellen.
docinto git-dependencies # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/craft-ai-integrations-d94a3593adcff504eaaad9e5aee4c84fd2f07a72/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "d94a3593adcff504eaaad9e5aee4c84fd2f07a72-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/craft-ai-integrations-d94a3593adcff504eaaad9e5aee4c84fd2f07a72" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/craft-libs-c09cc994ba803972cbf7ae7f0c911035a6f43ce4/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "c09cc994ba803972cbf7ae7f0c911035a6f43ce4-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/craft-libs-c09cc994ba803972cbf7ae7f0c911035a6f43ce4" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/egui-dab3e05b3ee4636814834c5d846e12ebcf133dc6/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "dab3e05b3ee4636814834c5d846e12ebcf133dc6-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/egui-dab3e05b3ee4636814834c5d846e12ebcf133dc6" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/harfbuzz-f32ed1e548eaa8852bff47e49a90629a013a2faa/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "f32ed1e548eaa8852bff47e49a90629a013a2faa-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/harfbuzz-f32ed1e548eaa8852bff47e49a90629a013a2faa" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/winit-60d49bec0ab21a0f085dd0f89587771d42fdeda4/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "60d49bec0ab21a0f085dd0f89587771d42fdeda4-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/winit-60d49bec0ab21a0f085dd0f89587771d42fdeda4" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/winprint.rs-74f630be45b711594abf990c76f9c5fac0d61b00/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "74f630be45b711594abf990c76f9c5fac0d61b00-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/winprint.rs-74f630be45b711594abf990c76f9c5fac0d61b00" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/winprint.rs-ec99944368d268c88e65fa9372312e7d89b3db2a/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "ec99944368d268c88e65fa9372312e7d89b3db2a-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/winprint.rs-ec99944368d268c88e65fa9372312e7d89b3db2a" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
