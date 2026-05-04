APP_NAME = DesktopToggle
BUNDLE = $(APP_NAME).app

.PHONY: build install clean

build:
	swiftc main.swift -o $(APP_NAME) -framework Cocoa
	mkdir -p $(BUNDLE)/Contents/MacOS
	cp $(APP_NAME) $(BUNDLE)/Contents/MacOS/
	cp Info.plist $(BUNDLE)/Contents/

install: build
	cp -R $(BUNDLE) /Applications/$(BUNDLE)
	open /Applications/$(BUNDLE)

clean:
	rm -rf $(APP_NAME) $(BUNDLE)
