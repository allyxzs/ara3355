CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3355-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3355 demo
grafico:
	./bin/ara3355 grafico assets/grafico.svg
serve:
	./bin/ara3355 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3355 demo
	./bin/ara3355 grafico /tmp/ara3355-grafico.svg
	diff assets/grafico.svg /tmp/ara3355-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3355-bin
clean:
	rm -f bin/ara3355-bin
