#!/usr/bin/env bash
 
KLAIDA=0
 
# 15 °C – paskutinis vėsus laipsnis
GAUTA=$(./oras.sh 15)
if [[ "$GAUTA" == "Vėsu" ]]; then
  echo "✅ 15: $GAUTA"
else
  echo "❌ 15: laukta Vėsu, gauta $GAUTA"
  KLAIDA=$((KLAIDA + 1))
fi
 
# 16 °C – pirmas šiltas laipsnis
GAUTA=$(./oras.sh 16)
if [[ "$GAUTA" == "Šilta" ]]; then
  echo "✅ 16: $GAUTA"
else
  echo "❌ 16: laukta Šilta, gauta $GAUTA"
  KLAIDA=$((KLAIDA + 1))
fi

#be argumentu
KODAS=0
./oras.sh 2>/dev/null || KODAS=$?
if [[ $KODAS -eq 2 ]]; then
  echo "✅ be argumentu klaidos kodas: $KODAS"
else
	echo "❌klaidos kodas ne 2, kodas: $KODAS"
fi	

if [[ $KLAIDA -ge 1  ]]; then
	exit 1
else
	echo "Ribų patikros pavyko"
fi
