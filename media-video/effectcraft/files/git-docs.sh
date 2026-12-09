# Lizenztexte der festgepinnten Git-Quellen.
docinto git-dependencies # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/craft-libs-33be35625e252cc4f06aa375b3b428521faea37d/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "33be35625e252cc4f06aa375b3b428521faea37d-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/craft-libs-33be35625e252cc4f06aa375b3b428521faea37d" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/craft-libs-8fa4db64a9bb943520259ea95331a303ba788f21/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "8fa4db64a9bb943520259ea95331a303ba788f21-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/craft-libs-8fa4db64a9bb943520259ea95331a303ba788f21" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/egui-b9770908e0f304896f9658d239a7b29cf8af1564/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "b9770908e0f304896f9658d239a7b29cf8af1564-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/egui-b9770908e0f304896f9658d239a7b29cf8af1564" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/filmcraft-e7345f6e04a9bb921c2613a6aa92d162edf39b3b/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "e7345f6e04a9bb921c2613a6aa92d162edf39b3b-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/filmcraft-e7345f6e04a9bb921c2613a6aa92d162edf39b3b" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/vectorcraft-6b3a6b8788ebcb420d69449199cbdf323888d27e/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "6b3a6b8788ebcb420d69449199cbdf323888d27e-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/vectorcraft-6b3a6b8788ebcb420d69449199cbdf323888d27e" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
local EBGEN_DOC EBGEN_DOC_REL # Paketbezogene vorbereitende Hilfsdaten.
while IFS= read -r -d "" EBGEN_DOC; do # Paketbezogene vorbereitende Hilfsdaten.
	EBGEN_DOC_REL=${EBGEN_DOC#"${WORKDIR}/winit-a517b3846ee8457d84ee4975110bfda6797c44dc/"} # Paketbezogene vorbereitende Hilfsdaten.
	newdoc "${EBGEN_DOC}" "a517b3846ee8457d84ee4975110bfda6797c44dc-${EBGEN_DOC_REL//\//_}" # Paketbezogene vorbereitende Hilfsdaten.
done < <(find "${WORKDIR}/winit-a517b3846ee8457d84ee4975110bfda6797c44dc" -type f \( -iname "license*" -o -iname "copying*" -o -iname "notice*" -o -path "*/fonts/*.txt" \) -print0) # Paketbezogene vorbereitende Hilfsdaten.
