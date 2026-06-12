#!/bin/bash
## SAFC - Sistema Anti-Furo de Caixa

# mover arquivos sem deixar rastros

mverase() {
  cp $1 $2
  shred -n 3 -zu $1
  #shred -n 3 -zu /storage/emulated/0/Pictures/.thumbnails/*
}

criar_caixa() {
  caixa=$(date +'%d-%m-%Y')
  if [ ! -d "caixas" ]; then
    mkdir "caixas"
  fi

  if [ ! -d "caixas/$caixa" ]; then
    mkdir "caixas/$caixa"
    mkdir "caixas/$caixa/PIX"
    mkdir "caixas/$caixa/OLEO"
    mkdir "caixas/$caixa/CARTAO"
    mkdir "caixas/$caixa/NOTINHA"
    mkdir "caixas/$caixa/DESCONTO"
    mkdir "caixas/$caixa/PROVAVALOR"
    touch "caixas/$caixa/PIX/.nomedia"
    touch "caixas/$caixa/CARTAO/.nomedia"
    touch "caixas/$caixa/NOTINHA/.nomedia"
    touch "caixas/$caixa/DESCONTO/.nomedia"
    touch "caixas/$caixa/PROVAVALOR/.nomedia"
    touch "caixas/$caixa/DESCONTO/nota.md"
    touch "caixas/$caixa/OLEO/oleos.json"
    echo "Caixa criada!!!"
  fi
}

criar_usuario() {
  echo "Digite o nome do usuário que será criado:"
  read user
  mkdir $user
}

informativo_menu() {
    verify_desconto=$(grep "\- \[ \]" caixas/$caixa_selecionado/DESCONTO/nota.md | wc -l)
  qt_op_geral=$(find caixas/$caixa_selecionado/ -type f | grep -v ".nomedia\|share.json\|nota.md.jenc\|nota.md\|oleos.json\|nota.md" | wc -l)
        echo "-----------------------------------"
        echo "Caixa: $caixa_selecionado"
        echo "Operacões realizadas: $qt_op_geral"
        if [ "$verify_desconto" -gt "0" ]; then
          echo "⚠️⛔FALTA DAR BAIXA EM $verify_desconto DESCONTO!!!⛔⚠️"
        fi
        echo "Tempo atual: $(date +'%d/%m/%Y %H:%M:%S')"
        echo "-----------------------------------"
}

abrir_usuario() {
   #selecionar usuário
   op_lista=""
}

selecionar_caixa() {
  caixa_selecionado=$(ls -t caixas/ | fzf --height 40% --header "Selecione o caixa")
}

abrir_caixa() {
  op_lista=""
  #criar_caixa
  selecionar_caixa
  while [ "$op_lista" != "0" ] ; do
      #caixa_selecionado=$(date +'%d-%m-%Y')
      echo "Selecionado: $caixa_selecionado"
      op_lista=""
        clear
      informativo_menu
        echo "1 - Registrar"
        echo "2 - Listar operação"
        echo "3 - Verificar furo (Manual)"
        echo "4 - Verificar furo (Automatizado) | programando..."
        echo "5 - Compartilhar Arquivo"
        echo "6 - Abrir Arquivo"
        echo "0 - Sair"
        echo "-----------------------------------"
        echo "Selecione a opção:"
        read op_lista
        case $op_lista in
        0)
          clear
        ;;
        1)
          registrar_menu
        ;;
        2)
          listar_menu
        ;;
        3)
          verificar_manual_menu
        ;;
        4)
          verificar_auto_menu
        ;;
        5)
          share_menu
        ;;
        6)
        abrir_arq_menu
        ;;
        esac

    #fi
  done
op_lista=""
}

registrar_menu() {
  op_lista=""
  clear
  while [ "$op_lista" != "0" ] ; do
  informativo_menu
        echo "1 - Registrar PIX💠"
        echo "2 - Registrar CARTÃO💳"
        echo "3 - Registrar NOTINHA📑"
        echo "4 - Registrar DESCONTO💸"
        echo "5 - Registrar nota de DESCONTO📝"
        echo "6 - Registrar PROVA DE VALOR 🔐"
        echo "7 - Calcular  DESCONTO💸"
        echo "8 - Registrar OLEO 🛢️"
        echo "0 - Sair"
        echo "-----------------------------------"
        echo "Selecione a opção:"
        read op_lista
        case $op_lista in
        0)
          clear
        ;;
        1)
          operacao="PIX"
          registrar_operacao
        ;;
        2)
          operacao="CARTAO"
          registrar_operacao
        ;;
        3)
          operacao="NOTINHA"
          registrar_operacao
        ;;
        4)
          operacao="DESCONTO"
          registrar_operacao
        ;;
        5)
          registrar_nota_desconto
        ;;
        6)
          operacao="PROVAVALOR"
          registrar_prova_de_valor
        ;;
        7)
          calculadora_de_desconto
        ;;
        8)
          operacao="OLEO"
          registrar_oleo
        ;;
        esac
  done
  op_lista=""
}

listar_menu() {
  op_lista=""
  clear
  while [ "$op_lista" != "0" ] ; do
  informativo_menu
        echo "1 - Listar PIX💠"
        echo "2 - Lista CARTÃO💳"
        echo "3 - Listar NOTINHA📑"
        echo "4 - Listar DESCONTO💸"
        echo "5 - Listar todos"
        echo "0 - Sair"
        echo "-----------------------------------"
        echo "Selecione a opção:"
        read op_lista
        case $op_lista in
        0)
          clear
        ;;
        1)
          operacao="PIX"
          listar_operacoes
        ;;
        2)
          operacao="CARTAO"
          listar_operacoes
        ;;
        3)
          operacao="NOTINHA"
          listar_operacoes
        ;;
        4)
          operacao="DESCONTO"
          listar_operacoes
        ;;
        5)
        operacao="*"
        listar_operacoes
        ;;
        esac
  done
  op_lista=""
}

verificar_manual_menu() {
  op_lista=""
  clear
  while [ "$op_lista" != "0" ] ; do
  informativo_menu
        echo "1 - Verificar PIX💠"
        echo "2 - Verificar CARTÃO💳"
        echo "3 - Verificar NOTINHA📑"
        echo "4 - Verificar DESCONTO💸"
        echo "5 - Verificar todos"
        echo "0 - Sair"
        echo "-----------------------------------"
        echo "Selecione a opção:"
        read op_lista
        case $op_lista in
        0)
          clear
        ;;
        1)
          operacao="PIX"
          verificar_manual_operacoes
        ;;
        2)
          operacao="CARTAO"
          verificar_manual_operacoes
        ;;
        3)
          operacao="NOTINHA"
          verificar_manual_operacoes
        ;;
        4)
          operacao="DESCONTO"
          verificar_manual_operacoes
        ;;
        5)
        operacao="*"
        verificar_manual_operacoes
        ;;
        esac
  done
  op_lista=""
}

verificar_auto_menu() {
  op_lista=""
  clear
  while [ "$op_lista" != "0" ] ; do
  informativo_menu
        echo "1 - Verificar PIX💠"
        echo "2 - Verificar CARTÃO💳"
        echo "3 - Verificar NOTINHA📑"
        echo "4 - Verificar DESCONTO💸"
        echo "5 - Verificar todos"
        echo "0 - Sair"
        echo "-----------------------------------"
        echo "Selecione a opção:"
        read op_lista
        case $op_lista in
        0)
          clear
        ;;
        1)
          operacao="PIX"
          verificar_auto_operacoes
        ;;
        2)
          operacao="CARTAO"
          verificar_auto_operacoes
        ;;
        3)
          operacao="NOTINHA"
          verificar_auto_operacoes
        ;;
        4)
          operacao="DESCONTO"
          verificar_auto_operacoes
        ;;
        5)
        operacao="*"
        verificar_auto_operacoes
        ;;
        esac
  done
  op_lista=""
}

listar_operacoes() {
  clear
  qt_op_geral=$(find caixas/$caixa_selecionado/ -type f | grep -v ".nomedia\|share.json\|nota.md.jenc\|nota.md\|oleos.json\|nota.md" | wc -l)
  operacoes_caixa=$(ls -tr caixas/$caixa_selecionado/$operacao)
  echo "$operacoes_caixa"
  echo "Operacões realizadas: $qt_op_geral"
}

verificar_manual_operacoes() {
  clear
  operacoes_caixa=$(find caixas/$caixa_selecionado/$operacao -type f | grep -v ".nomedia\|share.json\|nota.md.jenc\|nota.md\|oleos.json\|nota.md")
  mapfile -t op_cx <<< "$operacoes_caixa"
  op_lista=""
  cont_furo="0"
  op=""
    echo "-----------------------------------"
  for arq in "${op_cx[@]}"; do
    echo "Verificando $arq ..."
    echo "Abrindo imagem..."
    termux-share "$arq"
    echo "Imagem verificada?"
    echo "enter - para confirmar, 0 - não encontrada"
    read op
    if [ "$op" = "0" ]; then
      cont_furo=$(( $cont_furo + 1 ))
    fi
    echo "-----------------------------------"
  done
  echo "Modo de registro: $operacao"
  echo "Furos: $cont_furo"
}

verificar_auto_operacoes() {
  clear
  operacoes_caixa=$(find caixas/$caixa_selecionado/$operacao -type f | grep -v ".nomedia\|share.json\|nota.md.jenc\|nota.md\|oleos.json\|nota.md")
  mapfile -t op_cx <<< "$operacoes_caixa"
  op_lista=""
  cont_furo="0"
  op=""
    echo "-----------------------------------"
  for arq in "${op_cx[@]}"; do
    if [ -e "nota.jpg" ]; then
      shred -n 3 -zu nota.jpg
    fi
    echo "Verificando $arq ..."
    echo "Alterando a cor da imagem..."
    ffmpeg -i "$arq" -vf "format=gray,eq=contrast=2.5:brightness=0" nota.jpg &>/dev/null
    echo "Usando OCR para ler a imagem..."
    echo "-----------------------------------"
    echo "Saída:"
    tesseract nota.jpg - -l eng+por --psm 3 | grep -Eo "[0-9]{2}/[0-9]{2}/[0-9]{4} [0-9]{2}:[0-9]{2}:[0-9]{2}"
    echo "-----------------------------------"
    echo "Imagem verificada?"
    echo "enter - para confirmar, 0 - não encontrada"
    read op
    if [ "$op" = "0" ]; then
      cont_furo=$(( $cont_furo + 1 ))
    fi
    echo "-----------------------------------"
  done
  echo "Modo de registro: $operacao"
  echo "Furos: $cont_furo"
}

share_arq() {
  clear
  arq=$(find caixas/$caixa_selecionado/$operacao/ -type f | grep -v ".nomedia\|share.json\|nota.md.jenc\|oleos.json" | fzf --height 40% --header "Escolha o arquivo para compartilhar:")
  
  termux-share -a send $arq
}

share_menu() {
  op_lista=""
  clear
  while [ "$op_lista" != "0" ] ; do
  informativo_menu
        echo "1 - Compartilhar PIX💠"
        echo "2 - Compartilhar CARTÃO💳"
        echo "3 - Compartilhar NOTINHA📑"
        echo "4 - Compartilhar DESCONTO💸"
        echo "5 - Compartilhar todos"
        echo "0 - Sair"
        echo "-----------------------------------"
        echo "Selecione a opção:"
        read op_lista
        case $op_lista in
        0)
          clear
        ;;
        1)
          operacao="PIX"
          share_arq
        ;;
        2)
          operacao="CARTAO"
          share_arq
        ;;
        3)
          operacao="NOTINHA"
          share_arq
        ;;
        4)
          operacao="DESCONTO"
          share_arq
        ;;
        5)
           operacao="*"
           share_arq
        ;;
        esac
  done
  op_lista=""
}

abrir_arq_menu() {
  op_lista=""
  clear
  while [ "$op_lista" != "0" ] ; do
  informativo_menu
        echo "1 - Abrir PIX💠"
        echo "2 - Abrir CARTÃO💳"
        echo "3 - Abrir NOTINHA📑"
        echo "4 - Abrir DESCONTO💸"
        echo "5 - Abrir todos"
        echo "0 - Sair"
        echo "-----------------------------------"
        echo "Selecione a opção:"
        read op_lista
        case $op_lista in
        0)
          clear
        ;;
        1)
          operacao="PIX"
          abrir_arq
        ;;
        2)
          operacao="CARTAO"
          abrir_arq
        ;;
        3)
          operacao="NOTINHA"
          abrir_arq
        ;;
        4)
          operacao="DESCONTO"
          abrir_arq
        ;;
        5)
           operacao="*"
           abrir_arq
        ;;
        esac
  done
  op_lista=""
}

abrir_arq() {
  clear
  arq=$(find caixas/$caixa_selecionado/$operacao -type f | grep -v ".nomedia\|share.json" | fzf --height 40% --header "Escolha o arquivo para abrir:")

  termux-share -a view $arq
}

cap_foto_proofmode() {
  timestamp_atual=$(date +%s)
    am start --user 0 -a android.intent.action.VIEW -n org.witness.proofmode/org.witness.proofmode.camera.CameraActivity -f 0 org.witness.proofmode &>/dev/null
    echo "Pressione Enter para continuar."
    read ent
    dir_foto="/storage/emulated/0/DCIM/ProofMode"
    foto=$(ls -tr $dir_foto | tail -n 1)
    timestamp_foto=$(stat -c %Y "$dir_foto/$foto")
    if [ "$timestamp_atual" -lt "$timestamp_foto" ]; then
      cp $dir_foto/$foto caixas/$caixa_selecionado/$operacao/
    fi
}

cap_foto_graphene() {
  timestamp_atual=$(date +%s)
    am start --user 0 -a android.intent.action.VIEW -n app.grapheneos.camera/app.grapheneos.camera.ui.activities.CameraLauncher &>/dev/null
    echo "Pressione Enter para continuar."
    read ent
    dir_foto="/storage/emulated/0/DCIM/Camera"
    foto=$(ls -tr $dir_foto | tail -n 1)
    timestamp_foto=$(stat -c %Y "$dir_foto/$foto")
    if [ "$timestamp_atual" -lt "$timestamp_foto" ]; then
      cp $dir_foto/$foto caixas/$caixa_selecionado/$operacao/
    fi
}

calculadora_de_desconto() {
  clear
  echo "Deseja calcular a litragem ou o preço?"
        echo "1 - Litragem, 2 - Preço"
        read op_lista
        if [ "$op_lista" = "1" ]; then
          echo "Qual é o valor do desconto?"
          read valor_l1
          echo "Qual é o valor da litragem?"
          read valor_litragem
          #valor_l1=$(echo -n "$valor_l1" | tr "," ".")
        total_valor=$(echo "($valor_litragem / $valor_l1)" | bc)
        echo "Desconto: R$ $valor_litragem / R$ $valor_l1 = $total_valor L"
        fi

        if [ "$op_lista" = "2" ]; then
          echo "Qual é o valor do desconto?"
          read valor_l1
          valor_l1=$(echo -n "$valor_l1" | tr "," ".")
          echo "Qual é a Litragem?"
          read litragem
        total_valor=$(echo "($valor_l1 * $litragem)" | bc)
        echo "Desconto: R$ $valor_l1 x $litragem L = R$ $total_valor"
        fi
}

registrar_operacao() {
  clear
  op_lista=""
  while [ "$op_lista" != "0" ] ; do
  qt_op=$(ls caixas/$caixa_selecionado/$operacao/ | wc -l)
    echo "-----------------------------------"
    echo "Caixa: $caixa_selecionado"
    echo "Modo de registro: $operacao"
    echo "Quantidade de registro: $qt_op"
    echo "Tempo atual: $(date +'%d/%m/%Y %H:%M:%S')"
    echo "-----------------------------------"
    if [ "$operacao" = "PIX" ]; then
      echo "Gerando PIX..."
      echo "Recebedor: EMPRESA X Y E Z"
      echo "PIX Copiar e Colar: $(zbarimg --raw -q pix.jpg)"
      #qrencode -t ansiutf8 'CHAVE-PIX'
      termux-share -a view pix.jpg
      echo "Pressione Enter para continuar."
      read ent
    fi
    echo "Após tirar a foto, saia do app de camera"
    echo "Abrindo a camera..."
    timestamp_atual=$(date +%s)
    am start --user 0 -a android.intent.action.VIEW -n app.grapheneos.camera/app.grapheneos.camera.ui.activities.CameraLauncher &>/dev/null
    echo "Pressione Enter para continuar."
    read ent
    dir_foto="/storage/emulated/0/DCIM/Camera"
    foto=$(ls -tr $dir_foto | tail -n 1)
    timestamp_foto=$(stat -c %Y "$dir_foto/$foto")
    if [ "$timestamp_atual" -lt "$timestamp_foto" ]; then

    if [ "$operacao" != "DESCONTO" ]; then
      mverase $dir_foto/$foto caixas/$caixa_selecionado/$operacao/
      echo "Foto: $foto"
      echo "Teve DESCONTO?💸"
      echo "1 - sim, 0 - não"
      read -t 10 op_lista
        if [ "$op_lista" = "1" ]; then
        cp caixas/$caixa_selecionado/$operacao/$foto caixas/$caixa_selecionado/DESCONTO/
        echo "Deseja calcular a litragem ou o preço?"
        echo "1 - Litragem, 2 - Preço"
        read op_lista
        if [ "$op_lista" = "1" ]; then
          echo "Qual é o valor do desconto?"
          read valor_l1
          echo "Qual é o valor da litragem?"
          read valor_litragem
          #valor_l1=$(echo -n "$valor_l1" | tr "," ".")
        total_valor=$(echo "($valor_litragem / $valor_l1)" | bc)
        echo "Qual é o valor sem desconto?"
        read valor_original
        echo "Deixe um comentário:"
        read comentario
        diferenca=$(echo "($valor_original - $valor_litragem)" | bc)

        echo "- [ ] $(date +'[%d/%m/%Y %H:%M:%S]') Desconto: R$ $valor_litragem / R$ $valor_l1 = $total_valor L ||| Diferença do desconto: R$ $valor_original - R$ $valor_litragem = R$ $diferenca($comentario): \![$operacao](./$foto)" | sed 's/\\!/!/g'  >> caixas/$caixa_selecionado/DESCONTO/nota.md
        fi

        if [ "$op_lista" = "2" ]; then
          echo "Qual é o valor do desconto?"
          read valor_l1
          valor_l1=$(echo -n "$valor_l1" | tr "," ".")
          echo "Qual é a Litragem?"
          read litragem
        total_valor=$(echo "($valor_l1 * $litragem)" | bc)
        echo "Qual é o valor sem desconto?"
        read valor_original
        echo "Deixe um comentário:"
        read comentario
        diferenca=$(echo "($valor_original - $total_valor)" | bc)
        echo "- [ ] $(date +'[%d/%m/%Y %H:%M:%S]') Desconto: R$ $valor_l1 x $litragem L = R$ $total_valor ||| Diferença do desconto: R$ $valor_original - R$ $total_valor = R$ $diferenca ($comentario): \![$operacao](./$foto)" | sed 's/\\!/!/g'  >> caixas/$caixa_selecionado/DESCONTO/nota.md
        fi

        registrar_nota_desconto
        fi
    else
        mverase $dir_foto/$foto caixas/$caixa_selecionado/DESCONTO/
    fi

      if [ "$operacao" = "PIX" ]; then
        echo "Deseja compartilhar a foto?"
        echo "1 - sim, 0 - não"
        read op_lista
        if [ "$op_lista" = "1" ]; then
          termux-share -a send "caixas/$caixa_selecionado/PIX/$foto"
          op_lista=""
          exiftool -SourceFile -json -s "caixas/$caixa_selecionado/PIX/$foto" | jq '.[] + {Share:true}' >> caixas/$caixa_selecionado/PIX/share.json
        fi
      fi
      echo "Deseja capturar mais fotos?"
      echo "1 - sim, 0 - não"
      op_lista="0"
      read -t 10 op_lista
      if [ "$op_lista" = "0" ] || [ "$op_lista" = "" ]; then
        op_lista="0"
      fi
      else
        op_lista="0"
      fi
  done
  op_lista=""
}

registrar_oleo() {
  clear
  op_lista=""
  nome="ramirez"
  while [ "$op_lista" != "0" ] ; do
  timestamp=$(date +%s)
  echo "REGISTRADOR DE COMPROVANTE DE ÓLEO 🛢️"
  echo "Tire a foto do Óleo..."
  cap_foto_graphene

  dir_img=$(echo "$(pwd)/caixas/$caixa_selecionado/OLEO/$foto")
  hash_img=$(sha256sum "caixas/$caixa_selecionado/$operacao/$foto" | cut -c1-64)

  oleo=$(jo dir_foto="$dir_img" id_foto="$hash_img" timestamp="$timestamp")
  echo "$oleo" | jq
  echo "$oleo" >> caixas/$caixa_selecionado/OLEO/oleos.json
  echo "Deseja Compartilhar a foto do Comprovante 📃?"
    echo "Enter - SIM, 0 - NÃO"
    read op_share
    if [ "$op_share" != "0" ];then
      echo "FRENTISTA: $nome | ID FOTO: $hash_img" | termux-clipboard-set
      termux-share -a send "$dir_img"
    fi
  echo "Deseja inserir mais Comprovante?"
  echo "Enter - SIM, 0 - NÃO"
  read op_lista
  done
}

registrar_nota_desconto() {
  clear
  echo "Abrindo notas..."
  termux-share -a view caixas/$caixa_selecionado/DESCONTO/nota.md
}

registrar_prova_de_valor() {
  clear
  dinheiro="0"
  dir="/storage/emulated/0/Documents/Estudos/Projetos/gestao/SAFC/caixas/27-12-2024/PROVAVALOR"
  echo "Iniciando processo de registro monetário..."
#!/bin/bash

# Inicializa a variável dinheiro
dinheiro=0

# Pergunta quantas notas de 200
echo "Quantas notas de 200?"
read qt_200
dinheiro=$(echo "$dinheiro + ($qt_200 * 200)" | bc)

# Pergunta quantas notas de 100
echo "Quantas notas de 100?"
read qt_100
dinheiro=$(echo "$dinheiro + ($qt_100 * 100)" | bc)

# Pergunta quantas notas de 50
echo "Quantas notas de 50?"
read qt_50
dinheiro=$(echo "$dinheiro + ($qt_50 * 50)" | bc)

# Pergunta quantas notas de 20
echo "Quantas notas de 20?"
read qt_20
dinheiro=$(echo "$dinheiro + ($qt_20 * 20)" | bc)

# Pergunta quantas notas de 10
echo "Quantas notas de 10?"
read qt_10
dinheiro=$(echo "$dinheiro + ($qt_10 * 10)" | bc)

# Pergunta quantas notas de 5
echo "Quantas notas de 5?"
read qt_5
dinheiro=$(echo "$dinheiro + ($qt_5 * 5)" | bc)

# Pergunta quantas notas de 2
echo "Quantas notas de 2?"
read qt_2
dinheiro=$(echo "$dinheiro + ($qt_2 * 2)" | bc)

# Pergunta quantas moedas de 1
echo "Quantas moedas de 1?"
read qt_1
dinheiro=$(echo "$dinheiro + ($qt_1 * 1)" | bc)

# Pergunta quantas moedas de 50 centavos
echo "Quantas moedas de 50 centavos?"
read qt_050
dinheiro=$(echo "$dinheiro + ($qt_050 * 0.50)" | bc)

# Pergunta quantas moedas de 25 centavos
echo "Quantas moedas de 25 centavos?"
read qt_025
dinheiro=$(echo "$dinheiro + ($qt_025 * 0.25)" | bc)

# Pergunta quantas moedas de 10 centavos
echo "Quantas moedas de 10 centavos?"
read qt_010
dinheiro=$(echo "$dinheiro + ($qt_010 * 0.10)" | bc)

# Pergunta quantas moedas de 5 centavos
echo "Quantas moedas de 5 centavos?"
read qt_05
dinheiro=$(echo "$dinheiro + ($qt_05 * 0.05)" | bc)

# Exibe o total
timestamp=$(date +%s)
echo "Total: R$ $dinheiro"

  #jq . $dir/valores_$timestamp.json

  echo "Pressione Enter para continuar."
  echo "-----------------------------------"
  echo "Preparando ambiente para registrar provas..."
  echo "Abrindo a Camera..."
  echo "Registre a prova no ProofMode e salve na pasta do caixa atual..."
  echo "Caixa: $caixa_selecionado"
  cap_foto_proofmode
  hash_img=$(sha256sum "caixas/$caixa_selecionado/$operacao/$foto" | cut -c1-64)
  hash_img_inicio=$(echo "$hash_img" | cut -c1-9)
  hash_img_meio=$(echo "$hash_img" | cut -c25-33)
  hash_img_final=$(echo "$hash_img" | cut -c56-64)

  jo total="$dinheiro" 200="$qt_200" 100="$qt_100" 50="$qt_50" 20="$qt_20" 10="$qt_10" 5="$qt_5" 2="$qt_2" 1="$qt_1" 0_50="$qt_050" 0_25="$qt_025" 0_10="$qt_010" 0_5="$qt_05" timestamp="$timestamp" foto="$foto" foto_hash="$hash_img" > "caixas/$caixa_selecionado/$operacao/valores_$timestamp.json"
  echo "Depositado R$ $dinheiro. ID: $hash_img" | termux-clipboard-set
  echo "-----------------------------------"
  echo "Insira no envelope:"
  echo "-----------------------------------"
  echo "ID: $hash_img_inicio ... $hash_img_meio ... $hash_img_final"
  echo "Valor: R$ $dinheiro"
  echo "Seu nome [$(date +'%d/%m/%Y')]"
  echo "-----------------------------------"
}

listar_caixa() {
  clear
  caixas=$(ls caixas)
  echo "$caixas" | cat -n
}
clear
while true
do
  op_t=$(find caixas/ -type f | grep -v ".nomedia\|share.json\|nota.md.jenc\|nota.md\|oleos.json\|nota.md" | wc -l)
  echo "-----------------------------------"
	echo "[Sistema Anti-Furo de Caixa]"
	echo "Operações totais: $op_t"
	echo "Tempo atual: $(date +'%d/%m/%Y %H:%M:%S')"
  echo "-----------------------------------"
	echo "1 - Criar Caixa"
	echo "2 - Abrir Caixa"
	echo "3 - Listar caixas diarios"
	echo "0 - Sair"
	echo "Selecione:"
	read op
	clear
	case $op in
	0)
	  exit 0
	;;
	1)
	  criar_caixa
	;;
	2)
	  abrir_caixa
	;;
	3)
	  listar_caixa
	;;
	esac
done
