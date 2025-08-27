## Part 1. Запуск нескольких docker-контейнеров с использованием docker compose

### Напиши Dockerfile для каждого отдельного микросервиса. Необходимые зависимости описаны в материалах. В отчете отобрази размер собранных образов любого сервиса различными способами. ### 
<p align="center">
  <img src="./img/images.png" />
</p>

### Напиши docker-compose файл, который осуществляет корректное взаимодействие сервисов. Пробрось порты для доступа к gateway service и session service из локальной машины. Помощь по docker compose ты найдешь в материалах. ###
<p align="center">
  <img src="./img/docker-compose.png" />
</p>

### Собери и разверни веб-сервис с помощью написанного docker compose файла на локальной машине. ###
***Запускаем через команду docker-compose up***

### Прогони заготовленные тесты через postman и удостоверься, что все они проходят успешно. Инструкцию по запуску тестов можно найти в материалах. В отчете отобрази результаты тестирования. ###
<p align="center">
  <img src="./img/postman.png" />
</p>

## Part 2. Создание виртуальных машин

### Установи и инициализируй Vagrant в корне проекта. Напиши Vagrantfile для одной виртуальной машины. Перенеси в виртуальную машину исходный код веб-сервиса в рабочую директорию виртуальной машины. Помощь по vagrant ты найдешь в материалах. ###
<p>
  <img src="./img/vagrant-version.png" />
</p>
<p>
  <img src="./img/vagrant-conf.png" />
</p>
<p>
  <img src="./img/vagrant-up.png" />
</p>

### Зайди через консоль внутрь виртуальной машины. ###
<p>
  <img src="./img/vagrant-ssh.png" />
</p>

### Удостоверься, что исходный код встал, куда нужно ###
<p>
  <img src="./img/vagrant-ll.png" />
</p>

### Останови и уничтожь виртуальную машину. ###
***Останавливаем командой vagrant halt***
<p>
  <img src="./img/vagrant-destroy.png" />
</p>

## Part 3. Создание простейшего docker swarm

### Модифицируй Vagrantfile для создания трех машин: manager01, worker01, worker02. ###

<p align="center">
  <img src="./img/new_vagrant.png" />
</p>

### Напиши shell-скрипты для установки docker внутрь машин, инициализации и подключения к docker swarm. Помощь с docker swarm ты найдешь в материалах. ###
<p align="center">
  <img src="./img/script_worker.png" />
</p>
<p align="center">
  <img src="./img/script_manager.png" />
</p>

### Загрузи собранные образы на docker hub и модифицировать docker-compose файл для подгрузки расположенных на docker hub образов. ###
<p align="center">
  <img src="./img/dockerhub.png" />
</p>

### Подними виртуальные машины и перенести на менеджер docker-compose файл. Запусти стек сервисов, используя написанный docker-compose файл. ###
<p align="center">
  <img src="./img/stack_up.png" />
</p>
<p align="center">
  <img src="./img/services.png" />
</p>


### Настрой прокси на базе nginx для доступа к gateway service и session service по оверлейной сети. Сами gateway service и session service сделай недоступными напрямую. ###
<p align="center">
  <img src="./img/nginx.png" />
</p>

### Прогони заготовленные тесты через postman и удостоверься, что все они проходят успешно. В отчете отобрази результаты тестирования. ###
<p align="center">
  <img src="./img/tests.png" />
</p>

### Используя команды docker, отобрази в отчете распределение контейнеров по узлам. ###
<p align="center">
  <img src="./img/stack_ps.png" />
</p>
<p align="center">
  <img src="./img/node_ls.png" />
</p>

### Установи отдельным стеком Portainer внутри кластера. В отчете отобрази визуализацию распределения задач по узлам с помощью Portainer. ###
<p>
  <img src="./img/deploy_portainer.png" />
</p>
<p>
  <img src="./img/portainer_services.png" />
</p>
<p align="center">
  <img src="./img/portainer_home.png" />
</p>
<p align="center">
  <img src="./img/vizual.png" />
</p>