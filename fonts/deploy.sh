#!/bin/sh
set -e
if [ -f fonts/deploy.sh ] ; then
	cd fonts
fi
#DEST=anonymouspro.zip
#if [ ! -f "${DEST}" ] ; then
#curl --silent --output "${DEST}" https://www.marksimonson.com/assets/content/fonts/AnonymousPro-1_002.zip
#fi
#if [ ! -d "AnonymousPro-*" ] ; then
#unzip "${DEST}"
#fi
FONTDIR="${XDG_DATA_DIR}/fonts"
if [ "${FONTDIR}" == "/fonts" ] ; then
	FONTDIR="${HOME}/.local/share/fonts"
fi
echo "Installing into ${FONTDIR}..."
if [ ! -d "{FONTDIR}" ] ; then
	echo "Making ${FONTDIR}"
	mkdir -p "${FONTDIR}"
fi
#cp AnonymousPro-*/*.ttf ~/.local/share/fonts/
#rm -r AnonymousPro-*
#rm "${DEST}"
cp AnonymousPro/*.ttf "${FONTDIR}"
# SlatePro has a funny gap at the bottom that Slate does not have
#cp SlatePro/*.ttf "${FONTDIR}"
cp Slate/Slate.ttf Slate/Slate-Bold.ttf Slate/Slate-Medium.ttf Slate/Slate-Light.ttf "${FONTDIR}"
if [ -f VL-Gothic-Regular.ttf ] ; then
cp 'VL-Gothic-Regular.ttf' "${FONTDIR}"
fi
if [ -f SymbolsOnly/SymbolsNerdFontMono-Regular.ttf ] ; then
cp 'SymbolsOnly/SymbolsNerdFontMono-Regular.ttf' "${FONTDIR}"
fi
if [ -f 'Zenhei/wqy-zenhei.ttc' ] ; then
cp 'Zenhei/wqy-zenhei.ttc' "${FONTDIR}"
fi
fc-cache --force

