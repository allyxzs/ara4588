CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4588-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4588 demo
grafico:
	./bin/ara4588 grafico assets/grafico.svg
serve:
	./bin/ara4588 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4588 demo
	./bin/ara4588 grafico /tmp/ara4588-grafico.svg
	diff assets/grafico.svg /tmp/ara4588-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4588-bin
clean:
	rm -f bin/ara4588-bin
