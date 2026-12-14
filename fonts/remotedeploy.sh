#!/bin/sh
set -e
# This is a script to install these fonts using the rather insecure remote
# script method: curl https://host/path/remotedeploy.sh | sh
BASELOCATION="https://raw.githubusercontent.com/drcrane/configs/refs/heads/master/fonts/"
INSTALLDIR=$(mktemp -d)
FILES="AnonymousPro/AnonymousPro.ttf AnonymousPro/AnonymousPro-Bold.ttf AnonymousPro/AnonymousPro-Italic.ttf AnonymousPro/AnonymousPro-BoldItalic.ttf"
cd ${INSTALLDIR}
mkdir -p fonts/AnonymousPro
cd fonts/AnonymousPro
set -- ${FILES}
while [ -n "$1" ]
do
	FILE="${1}"
	echo "${FILE}..."
	curl --silent -O "${BASELOCATION}${FILE}"
	shift
done
cd ..
mkdir Slate
cd Slate
FILES="Slate/Slate.ttf Slate/Slate-Italic.ttf Slate/Slate-Bold.ttf Slate/Slate-Bold-Italic.ttf Slate/Slate-Medium.ttf Slate/Slate-Medium-Italic.ttf"
set -- ${FILES}
while [ -n "$1" ]
do
	FILE="${1}"
	echo "${FILE}..."
	curl --silent -O "${BASELOCATION}${FILE}"
	shift
done
cd ..
mkdir SymbolsOnly
cd SymbolsOnly
curl --silent -O "${BASELOCATION}SymbolsOnly/SymbolsNerdFontMono-Regular.ttf"
cd ..
curl --silent -O "${BASELOCATION}/deploy.sh"
chmod +x deploy.sh
cd ..
fonts/deploy.sh
cd ${HOME}
rm -r ${INSTALLDIR}

