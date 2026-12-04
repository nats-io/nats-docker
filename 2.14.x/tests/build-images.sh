#!/usr/bin/env bash
set -ex

ver=(NATS_SERVER 2.14.11-RC.2)

(
	cd "../alpine3.25"
	docker build --tag nats:${ver[1]}-alpine3.25 .
)

(
	cd "../scratch"
	docker build --tag nats:${ver[1]}-scratch .
)
