CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4970-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4970 demo
grafico:
	./bin/ara4970 grafico assets/grafico.svg
serve:
	./bin/ara4970 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4970 demo
	./bin/ara4970 grafico /tmp/ara4970-grafico.svg
	diff assets/grafico.svg /tmp/ara4970-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4970-bin
clean:
	rm -f bin/ara4970-bin
