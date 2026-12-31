CC ?= gcc
CFLAGS ?= -O2 -Wall -Wextra -Werror=implicit-function-declaration
GTK_CFLAGS := $(shell pkg-config --cflags gtk+-3.0)
GTK_LIBS := $(shell pkg-config --libs gtk+-3.0)
GIO_CFLAGS := $(shell pkg-config --cflags gio-2.0)
GIO_LIBS := $(shell pkg-config --libs gio-2.0)

BINARIES := motiusd motius-glass-ui motius-store-ui motius-update-ui motius-webapps-ui \
            motius-boot-ui motius-bench-ui motius-welcome-ui

.PHONY: all clean

all: $(BINARIES)

motiusd: motiusd.c
	$(CC) $(CFLAGS) -o $@ $< $(GIO_CFLAGS) $(GIO_LIBS)

motius-glass-ui: motius-glass-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS) -lm

motius-store-ui: motius-store-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS)

motius-update-ui: motius-update-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS)

motius-webapps-ui: motius-webapps-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS)

motius-boot-ui: motius-boot-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS)

motius-bench-ui: motius-bench-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS) -lm

motius-welcome-ui: motius-welcome-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS)

clean:
	rm -f $(BINARIES)
