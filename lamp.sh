#! /bin/bash

case $1 in
	"build")
		exec docker compose -f ~/c-side/lamp/docker-compose.yml up -d --build
		;;
	"up")
		exec docker compose -f ~/c-side/lamp/docker-compose.yml up -d
		;;
	"down")
		exec docker compose -f ~/c-side/lamp/docker-compose.yml down
		;;
	*)
		echo "Not a valid argument"
		;;
esac
