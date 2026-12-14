
.PHONY: all FORCE

all: README.md

README.md: FORCE
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "## Project Information" >> README.md
	@echo "" >> README.md
	@echo "Execution date and time:" >> README.md
	@date '+%d/%m/%Y %H:%M:%S' >> README.md
	@echo "" >> README.md
	@echo "Number of lines in guessinggame.sh:" >> README.md
	@echo "$$(wc -l < guessinggame.sh)" >> README.md

FORCE: