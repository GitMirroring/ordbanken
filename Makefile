# Ordbanken – Skript og fullformsordlister for oppslag i Norsk ordbank.
#
# Copyright © 2008, 2009 Karl Ove Hufthammer
# karl@huftis.org
#
# Copyright © 2008, 2009 Karl Ove Hufthammer <karl@huftis.org>.
#
#     This file is part of Ordbanken.
#
#     Ordbanken is free software: you can redistribute it and/or modify
#     it under the terms of the GNU General Public License as published by
#     the Free Software Foundation, either version 3 of the License, or
#     (at your option) any later version.
#
#     This program is distributed in the hope that it will be useful,
#     but WITHOUT ANY WARRANTY; without even the implied warranty of
#     MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#     GNU General Public License for more details.
#
#     You should have received a copy of the GNU General Public License
#     along with this program.  If not, see <http://www.gnu.org/licenses/>.

# Kor skal ting installerast:
PREFIX=/usr/local

# Mappeadresse brukt i skripta
BUILT_IN_PREFIX=/usr

# Kor datafilene skal installerast:
DATA_PREFIX=$(PREFIX)/share/ordbanken/


# «make» utan argument gjev informasjon om installering.
all:
	@echo
	@echo "Ordbanken treng ikkje kompilerast. Køyr"
	@echo "  make install"
	@echo "(som rotbrukar) for å installera."
	@echo
	@echo "Køyr eventuelt"
	@echo "  make install PREFIX=adresse"
	@echo "for å installera til ein annan stad"
	@echo "enn «/usr/local»."
	@echo


# Installer ordbankskripta og fullformsordlistene:
install:
	@echo
	@echo "Installerer Ordbanken til mappa «$(PREFIX)»."
	@echo
	@mkdir -p $(PREFIX)/bin
	@cp -vf skript/ordbanken $(PREFIX)/bin
	@sed -i s%$(BUILT_IN_PREFIX)%$(PREFIX)% $(PREFIX)/bin/ordbanken
	@chmod 755 $(PREFIX)/bin/ordbanken
	@mkdir -p $(DATA_PREFIX)
	@cp -vt $(DATA_PREFIX) *.txt
	@mkdir -vp /etc/bash_completion.d
	@cp -vf skript/bash_completion_ordbanken /etc/bash_completion.d/ordbanken
	@sed -i s%$(BUILT_IN_PREFIX)%$(PREFIX)% /etc/bash_completion.d/ordbanken
	@chmod 755 /etc/bash_completion.d/ordbanken
	@echo


clean:
	@echo
	@echo "Ordbanken har ingen kompilerte filer, så"
	@echo "det er unødvendig å reinska opp."
	@echo

releaseclean: clean
distclean: clean


# Avinstaller ordbankskripta og fullformsordlistene.
# Sjå til at PREFIX-variabelen er lik som han var
# når du installerte.
uninstall:
	@echo
	@echo "Avinstallerer ordbanken frå «$(DATA_PREFIX)»."
	@echo
	@rm -vf $(PREFIX)/bin/ordbanken
	@rm -vf /etc/bash_completion.d/ordbanken
	@rm -vrf $(DATA_PREFIX)
	@echo
