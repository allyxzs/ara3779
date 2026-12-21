CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3779-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3779 demo
grafico:
	./bin/ara3779 grafico assets/grafico.svg
serve:
	./bin/ara3779 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3779 demo
	./bin/ara3779 grafico /tmp/ara3779-grafico.svg
	diff assets/grafico.svg /tmp/ara3779-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3779-bin
clean:
	rm -f bin/ara3779-bin
