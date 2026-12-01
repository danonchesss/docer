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



# 1. Создаём исходное меню в main
git switch main
echo "cafe: Байт и Бит
menu:
  - name: Пицца «Компилятор»
    price: 350
  - name: Лимонад «Push»
    price: 120" > menu.yaml

git add menu.yaml
git commit -m "Создал базовое меню кафе"

# 2. Ветка осенней распродажи (снижаем цену и добавляем блюдо)
git switch -c autumn-sale
echo "cafe: Байт и Бит
menu:
  - name: Пицца «Компилятор»
    price: 290
  - name: Лимонад «Push»
    price: 120
  - name: Бургер «Hotfix»
    price: 250" > menu.yaml

git add menu.yaml
git commit -m "Осенняя акция: скидка на пиццу и новый бургер"

# 3. Ветка от шефа (поднимаем цену и переименовываем пиццу)
git switch main
git switch -c chef-special
echo "cafe: Байт и Бит
menu:
  - name: Трюфельная пицца «Senior Компилятор»
    price: 550
  - name: Лимонад «Push»
    price: 120" > menu.yaml

git add menu.yaml
git commit -m "Спецпредложение шефа: премиум-пицца"

# 4. Сливаем обе ветки в main (получаем конфликт на втором слиянии)
git switch main
git merge autumn-sale
git merge chef-special

# 5. Разрешаем конфликт (компромиссное название, цена + сохраняем бургер)
echo "cafe: Байт и Бит
menu:
  - name: Пицца «Компилятор Gold»
    price: 420
  - name: Лимонад «Push»
    price: 120
  - name: Бургер «Hotfix»
    price: 250" > menu.yaml

git add menu.yaml
git commit -m "Разрешил конфликт меню: компромиссная пицца"

# 6. Выводим граф для перерисовки в тетрадь
git log --oneline --graph --all
