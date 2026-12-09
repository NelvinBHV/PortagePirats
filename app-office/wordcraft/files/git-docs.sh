# Lizenztexte der festgepinnten Git-Quellen.
docinto git-dependencies # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/craft-ai-integrations-d94a3593adcff504eaaad9e5aee4c84fd2f07a72/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "d94a3593adcff504eaaad9e5aee4c84fd2f07a72-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/craft-ai-integrations-d94a3593adcff504eaaad9e5aee4c84fd2f07a72" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/craft-libs-476e89cae7da3095924a405860d376087ea8b6b2/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "476e89cae7da3095924a405860d376087ea8b6b2-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/craft-libs-476e89cae7da3095924a405860d376087ea8b6b2" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/egui-399fc6e0ea65059e37de680f11ebbd177bf7d4ff/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "399fc6e0ea65059e37de680f11ebbd177bf7d4ff-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/egui-399fc6e0ea65059e37de680f11ebbd177bf7d4ff" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/harfbuzz-f32ed1e548eaa8852bff47e49a90629a013a2faa/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "f32ed1e548eaa8852bff47e49a90629a013a2faa-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/harfbuzz-f32ed1e548eaa8852bff47e49a90629a013a2faa" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/winit-3fd7ae64762f82a73b78bd24f453f82c4291067d/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "3fd7ae64762f82a73b78bd24f453f82c4291067d-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/winit-3fd7ae64762f82a73b78bd24f453f82c4291067d" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/winprint.rs-64e7afd4d1483512385012c340ecaaaf0f3beb7f/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "64e7afd4d1483512385012c340ecaaaf0f3beb7f-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/winprint.rs-64e7afd4d1483512385012c340ecaaaf0f3beb7f" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/winprint.rs-8ae097ef941b432b0e7671b1ec3a506800e65e57/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "8ae097ef941b432b0e7671b1ec3a506800e65e57-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/winprint.rs-8ae097ef941b432b0e7671b1ec3a506800e65e57" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
