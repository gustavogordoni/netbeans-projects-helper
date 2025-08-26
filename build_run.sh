#!/bin/bash

# ============================================
# Script para buildar e executar projetos Java NetBeans sem Ant
# ============================================

# Função para exibir erro e sair
function error_exit {
    echo "Erro: $1" >&2
    exit 1
}

# Verifica se está em um diretório NetBeans válido
if [ ! -d "src" ]; then
    error_exit "Este script deve ser executado a partir da raiz do projeto NetBeans (onde está a pasta src/)."
fi

# Cria diretório build/classes se não existir
mkdir -p build/classes || error_exit "Não foi possível criar build/classes."

# Build do projeto com javac
echo "Compilando o projeto com javac..."
# Lista todos os arquivos .java
SRC_FILES=$(find src -name "*.java")
if [ -z "$SRC_FILES" ]; then
    error_exit "Nenhum arquivo .java encontrado em src/"
fi

# Compila todos os arquivos .java para build/classes
javac -d build/classes $SRC_FILES
if [ $? -ne 0 ]; then
    error_exit "Falha ao compilar os arquivos .java"
fi

# Detecta packages
PACKAGES=$(find src -mindepth 1 -maxdepth 2 -type d | sed 's|^src/||')

if [ -z "$PACKAGES" ]; then
    error_exit "Nenhum package encontrado em src/"
fi

echo
echo "Packages encontrados no projeto:"
select PACKAGE in $PACKAGES "Todos os packages"; do
    if [ -z "$PACKAGE" ]; then
        echo "Seleção inválida. Tente novamente."
    else
        break
    fi
done

# Lista classes com main
MAIN_CLASSES=()
if [ "$PACKAGE" == "Todos os packages" ]; then
    CLASS_FILES=$(find build/classes -name "*.class")
else
    CLASS_FILES=$(find build/classes/$PACKAGE -name "*.class")
fi

for CLASS_FILE in $CLASS_FILES; do
    # Converte caminho para package.class
    CLASS_PATH=${CLASS_FILE#build/classes/}
    CLASS_NAME=$(echo $CLASS_PATH | sed 's|/|.|g' | sed 's|.class$||')
    
    # Verifica se contém método main
    if javap -public "$CLASS_FILE" 2>/dev/null | grep -q "public static void main"; then
        MAIN_CLASSES+=("$CLASS_NAME")
    fi
done

if [ ${#MAIN_CLASSES[@]} -eq 0 ]; then
    error_exit "Nenhuma classe com método main encontrada."
fi

echo
echo "Classes com método main encontradas:"
select MAIN_CLASS in "${MAIN_CLASSES[@]}"; do
    if [ -z "$MAIN_CLASS" ]; then
        echo "Seleção inválida. Tente novamente."
    else
        break
    fi
done

# Executa a classe escolhida
echo
echo "Executando $MAIN_CLASS..."
java -cp build/classes "$MAIN_CLASS" || error_exit "Falha ao executar a classe $MAIN_CLASS"
