#!/bin/bash

# Variables
HDFS_BASE_PATH=/BDDC
LOCAL_TP_DIR=~/tp_local

echo "=== 1. Création de l’arborescence HDFS ==="
hdfs dfs -mkdir -p $HDFS_BASE_PATH/JAVA/TPs
hdfs dfs -mkdir -p $HDFS_BASE_PATH/JAVA/Cours
hdfs dfs -mkdir -p $HDFS_BASE_PATH/CPP/TPs
hdfs dfs -mkdir -p $HDFS_BASE_PATH/CPP/Cours

echo "=== 2. Création et ajout de contenu dans les fichiers CoursCPP ==="
echo "Contenu du cours CPP 1" | hdfs dfs -put - $HDFS_BASE_PATH/CPP/Cours/CoursCPP1
echo "Contenu du cours CPP 2" | hdfs dfs -put - $HDFS_BASE_PATH/CPP/Cours/CoursCPP2
echo "Contenu du cours CPP 3" | hdfs dfs -put - $HDFS_BASE_PATH/CPP/Cours/CoursCPP3

echo "=== 3. Affichage du contenu des fichiers CPP ==="
hdfs dfs -cat $HDFS_BASE_PATH/CPP/Cours/CoursCPP1
hdfs dfs -cat $HDFS_BASE_PATH/CPP/Cours/CoursCPP2
hdfs dfs -cat $HDFS_BASE_PATH/CPP/Cours/CoursCPP3

echo "=== 4. Copie des fichiers CPP vers JAVA ==="
hdfs dfs -cp $HDFS_BASE_PATH/CPP/Cours/CoursCPP1 $HDFS_BASE_PATH/JAVA/Cours/
hdfs dfs -cp $HDFS_BASE_PATH/CPP/Cours/CoursCPP2 $HDFS_BASE_PATH/JAVA/Cours/
hdfs dfs -cp $HDFS_BASE_PATH/CPP/Cours/CoursCPP3 $HDFS_BASE_PATH/JAVA/Cours/

echo "=== 5. Suppression et renommage dans JAVA ==="
hdfs dfs -rm $HDFS_BASE_PATH/JAVA/Cours/CoursCPP3
hdfs dfs -mv $HDFS_BASE_PATH/JAVA/Cours/CoursCPP1 $HDFS_BASE_PATH/JAVA/Cours/CoursJAVA1
hdfs dfs -mv $HDFS_BASE_PATH/JAVA/Cours/CoursCPP2 $HDFS_BASE_PATH/JAVA/Cours/CoursJAVA2

echo "=== 6. Création des fichiers locaux ==="
mkdir -p $LOCAL_TP_DIR
echo "TP1 CPP content" > $LOCAL_TP_DIR/TP1CPP
echo "TP2 CPP content" > $LOCAL_TP_DIR/TP2CPP
echo "TP1 JAVA content" > $LOCAL_TP_DIR/TP1JAVA
echo "TP2 JAVA content" > $LOCAL_TP_DIR/TP2JAVA
echo "TP3 JAVA content" > $LOCAL_TP_DIR/TP3JAVA

echo "=== 7. Copie des fichiers locaux vers HDFS ==="
hdfs dfs -put $LOCAL_TP_DIR/TP1CPP $HDFS_BASE_PATH/CPP/TPs/
hdfs dfs -put $LOCAL_TP_DIR/TP2CPP $HDFS_BASE_PATH/CPP/TPs/
hdfs dfs -put $LOCAL_TP_DIR/TP1JAVA $HDFS_BASE_PATH/JAVA/TPs/
hdfs dfs -put $LOCAL_TP_DIR/TP2JAVA $HDFS_BASE_PATH/JAVA/TPs/
hdfs dfs -put $LOCAL_TP_DIR/TP3JAVA $HDFS_BASE_PATH/JAVA/TPs/

echo "=== 8. Affichage récursif du contenu de BDDC ==="
hdfs dfs -ls -R $HDFS_BASE_PATH

echo "=== 9. Suppression du fichier TP1CPP de CPP/TPs ==="
hdfs dfs -rm $HDFS_BASE_PATH/CPP/TPs/TP1CPP

echo "=== 10. Suppression du répertoire JAVA avec son contenu ==="
hdfs dfs -rm -r $HDFS_BASE_PATH/JAVA

echo "=== TP terminé avec succès ==="
