#!/bin/bash

# Verifica se o arquivo m3u foi fornecido como argumento
if [ -z "$1" ]; then
  echo "Uso: $0 <arquivo.m3u>"
  exit 1
fi

# Arquivo m3u de entrada
ARQUIVO_M3U="$1"

# Verifica se o arquivo existe
if [ ! -f "$ARQUIVO_M3U" ]; then
  echo "Erro: Arquivo '$ARQUIVO_M3U' não encontrado."
  exit 1
fi

# Itera sobre cada linha do arquivo
while IFS= read -r linha; do
  # Remove espaços em branco no início e fim da linha
  linha=$(echo "$linha" | tr -d '[:space:]')

  # Ignora linhas que começam com # (comentários m3u)
  if [[ "$linha" =~ ^# ]]; then
    continue
  fi

  # Ignora linhas vazias
  if [ -z "$linha" ]; then
    continue
  fi

  # Imprime o comando VLC para reproduzir a URL
  echo "vlc \"$linha\""
done < "$ARQUIVO_M3U"

exit 0
