#!/bin/bash

# Verifica se o nome do arquivo M3U foi fornecido como argumento
if [ -z "$1" ]; then
  echo "Uso: $0 <arquivo_m3u>"
  exit 1
fi

ARQUIVO_M3U="$1"

# Verifica se o arquivo M3U existe
if [ ! -f "$ARQUIVO_M3U" ]; then
  echo "Erro: Arquivo '$ARQUIVO_M3U' não encontrado."
  exit 1
fi

# Processa cada linha do arquivo M3U
while IFS= read -r linha; do
  # Ignora linhas que começam com # (comentários M3U)
  if [[ "$linha" =~ ^# ]]; then
    continue
  fi

  # Ignora linhas vazias
  if [ -z "$linha" ]; then
    continue
  fi

  # Cria o comando vlc
  COMANDO_VLC="vlc '$linha'"

  # Imprime o comando
  echo "$COMANDO_VLC"

  # Aguarda o usuário pressionar Enter
  read -n 1 -s -r -p "Pressione Enter para executar o comando acima..."

  echo "" # Nova linha para melhor formatação

  # Executa o comando (opcional, pode ser removido se quiser apenas listar)
  eval "$COMANDO_VLC"

  echo "" # Nova linha para separar os comandos
done < "$ARQUIVO_M3U"

echo "Fim da lista."

exit 0
