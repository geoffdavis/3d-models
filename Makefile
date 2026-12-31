# Rebuild every STL and preview image from the OpenSCAD sources.
#   make          build everything
#   make clean    remove the generated files
# Needs OpenSCAD 2024+ (for the manifold backend).

OPENSCAD ?= openscad
SCAD = $(OPENSCAD) --backend=manifold --export-format=binstl
PREVIEW = $(OPENSCAD) --colorscheme=Tomorrow --imgsize=1200,900 --viewall --autocenter
# full render for clean images; the assembled case view needs preview mode for
# its transparent lid and ghosted board
PNG = $(PREVIEW) --render

RPI = rpi-din-mount/rpi_din_mount.scad
SWB = switchbot-mortise-adapter/switchbot-mortise-adapter.scad
CJ = cjmcu-4232-case/cjmcu4232_case.scad
MRF = minka-rf-enclosure/minka_rf_enclosure.scad
TG = typhon-grom-light-mount/grom_light_mount.scad

RPI_VARIANTS = all left center right
RPI_STL = $(foreach v,$(RPI_VARIANTS),rpi-din-mount/stl/rpi_din_mount_$(v).stl)
CJ_PARTS = tray lid caps fit_test
CJ_STL = $(foreach p,$(CJ_PARTS),cjmcu-4232-case/stl/$(p).stl) \
         $(foreach p,tray lid,cjmcu-4232-case/stl/$(p)_no_anchors.stl)

MRF_STL = $(foreach p,tray lid fit_test,minka-rf-enclosure/stl/$(p).stl)

TG_STL = $(foreach p,rear front front_flat fit_test,typhon-grom-light-mount/stl/$(p).stl)

STL = $(RPI_STL) switchbot-mortise-adapter/stl/switchbot-mortise-adapter.stl $(CJ_STL) $(MRF_STL) $(TG_STL)
IMG = rpi-din-mount/images/rpi_din_mount_all.png \
      rpi-din-mount/images/rpi_din_mount_left.png \
      switchbot-mortise-adapter/images/switchbot-mortise-adapter.png \
      cjmcu-4232-case/images/assembled.png \
      cjmcu-4232-case/images/top_view.png \
      minka-rf-enclosure/images/assembled.png \
      minka-rf-enclosure/images/tray.png \
      minka-rf-enclosure/images/stack.png \
      typhon-grom-light-mount/images/rear.png \
      typhon-grom-light-mount/images/front.png \
      typhon-grom-light-mount/images/front_on_tower.png

all: $(STL) $(IMG)

rpi-din-mount/stl/rpi_din_mount_%.stl: $(RPI)
	@mkdir -p $(@D)
	$(SCAD) -D 'clip_position="$*"' -o $@ $<

rpi-din-mount/images/rpi_din_mount_%.png: $(RPI)
	@mkdir -p $(@D)
	$(PNG) --camera=0,0,0,55,0,25,0 -D 'clip_position="$*"' -o $@ $<

switchbot-mortise-adapter/stl/%.stl: switchbot-mortise-adapter/%.scad
	@mkdir -p $(@D)
	$(SCAD) -o $@ $<

switchbot-mortise-adapter/images/%.png: switchbot-mortise-adapter/%.scad
	@mkdir -p $(@D)
	$(PNG) --camera=0,0,0,60,0,30,0 -o $@ $<

cjmcu-4232-case/stl/%_no_anchors.stl: $(CJ)
	@mkdir -p $(@D)
	$(SCAD) -D 'part="$*"' -D zip_anchors=false -o $@ $<

cjmcu-4232-case/stl/%.stl: $(CJ)
	@mkdir -p $(@D)
	$(SCAD) -D 'part="$*"' -o $@ $<

cjmcu-4232-case/images/assembled.png: $(CJ)
	@mkdir -p $(@D)
	$(PREVIEW) --camera=0,0,0,55,0,205,0 -D 'part="assembled"' -o $@ $<

cjmcu-4232-case/images/top_view.png: $(CJ)
	@mkdir -p $(@D)
	$(PNG) --camera=0,0,0,0,0,0,0 --projection=o -D 'part="top_view"' -o $@ $<

cjmcu-4232-case/images/%.png: $(CJ)
	@mkdir -p $(@D)
	$(PNG) --camera=0,0,0,55,0,25,0 -D 'part="$*"' -o $@ $<

minka-rf-enclosure/stl/%.stl: $(MRF) minka-rf-enclosure/minka_stack.scad
	@mkdir -p $(@D)
	$(SCAD) -D 'part="$*"' -o $@ $<

minka-rf-enclosure/images/assembled.png: $(MRF) minka-rf-enclosure/minka_stack.scad
	@mkdir -p $(@D)
	$(PREVIEW) --camera=0,0,0,55,0,205,0 -D 'part="assembled"' -o $@ $<

minka-rf-enclosure/images/stack.png: $(MRF) minka-rf-enclosure/minka_stack.scad
	@mkdir -p $(@D)
	$(PREVIEW) --camera=0,0,0,60,0,200,0 -D 'part="stack"' -o $@ $<

minka-rf-enclosure/images/tray.png: $(MRF)
	@mkdir -p $(@D)
	$(PNG) --camera=0,0,0,55,0,25,0 -D 'part="tray"' -o $@ $<

typhon-grom-light-mount/stl/%.stl: $(TG) typhon-grom-light-mount/grom_dims.scad
	@mkdir -p $(@D)
	$(SCAD) -D 'part="$*"' -o $@ $<

typhon-grom-light-mount/images/front_on_tower.png: $(TG) typhon-grom-light-mount/grom_dims.scad
	@mkdir -p $(@D)
	$(PREVIEW) --camera=0,0,0,25,0,15,0 -D 'part="front_on_tower"' -o $@ $<

typhon-grom-light-mount/images/%.png: $(TG) typhon-grom-light-mount/grom_dims.scad
	@mkdir -p $(@D)
	$(PNG) --camera=0,0,0,55,0,25,0 -D 'part="$*"' -o $@ $<

clean:
	rm -f $(STL) $(IMG)

.PHONY: all clean
