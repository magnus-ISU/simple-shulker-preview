MOD_VERSION := $(shell grep '^mod_version' gradle.properties | sed 's/.*= *//')
ARCHIVES_NAME := $(shell grep '^archives_base_name' gradle.properties | sed 's/.*= *//')
JAR_NAME := $(ARCHIVES_NAME)-$(MOD_VERSION).jar

.PHONY: all build clean

all: build

build:
	./gradlew build
	cp build/libs/$(JAR_NAME) .

clean:
	./gradlew clean
	rm -f $(JAR_NAME)
