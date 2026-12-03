#!/bin/bash

echo "Telechargement de la source..."

curl -L -o ./data/brazilian-ecommerce.zip\
  https://www.kaggle.com/api/v1/datasets/download/olistbr/brazilian-ecommerce

echo "Dézippage du fichier..."

unzip ./data/brazilian-ecommerce.zip -d ./data/

echo "Supression du zip d origine"

rm ./data/brazilian-ecommerce.zip
