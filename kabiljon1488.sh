git switch -c hero/cybercat && \
mkdir -p heroes && \
cat « 'EOF' > heroes/cybercat.md
# Кибер-Кот (CyberCat)

Ночной защитник серверов, обладающий **невероятной** реакцией и способностью взламывать любые системы одним прикосновением лапы.

## Суперсилы
* Ночное зрение в инфракрасном спектре
* Мгновенное чтение чужого исходного кода
* Прыжки по крышам небоскрёбов без потери равновесия

## Характеристики

| Характеристика | Значение |
| :--- | :---: |
| Сила | 7 / 10 |
| Скорость | 10 / 10 |
| Ум | 9 / 10 |

## Цитата
> «Даже у самого сложного бага есть уязвимость, если смотреть на него в темноте».
EOF
git add heroes/cybercat.md && \
git commit -m "Добавил описание героя CyberCat" && \
cat « 'EOF' > heroes/cybercat.json
{
  "name": "CyberCat",
  "level": 85,
  "canFly": false,
  "powers": [
    "Infrared vision",
    "Code reading",
    "Super agility"
  ]
}
EOF
git add heroes/cybercat.json && \
git commit -m "Добавил технические данные героя CyberCat" && \
git push -u origin hero/cybercat && \
git switch main && \
git merge hero/cybercat && \
git push origin main
