.venv:
	uv venv
	uv pip install --native-tls --upgrade pip

.PHONY: build
build: build-ui .venv
	uv build --native-tls

.PHONY: lock
lock: .venv
	uv lock --native-tls

.PHONY: install
install: .venv
	uv pip install --native-tls --editable .

.PHONY: build-ui
build-ui: install .venv
	make -C ranchalert-ui version
	cd ranchalert-ui; flutter pub get
	cd ranchalert-ui; flutter build web --release --no-web-resources-cdn --pwa-strategy=none
	mkdir --parents ranchalert/ranchalert-ui
	rsync -av --delete ranchalert-ui/build/web/ ranchalert/ranchalert-ui/

.PHONY: clean
clean:
	rm -rf dist .venv ranchalert.egg-info ranchalert/ranchalert-ui
