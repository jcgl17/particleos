DISTRIBUTION := fedora
DISTRIBUTION_RELEASE := 45

BIN_DIR := mkosi.profiles/custom/mkosi.extra/usr/local/bin
PACKAGES_DIR := mkosi.profiles/custom/mkosi.packages
btdu := $(BIN_DIR)/btdu
fish-lsp := $(BIN_DIR)/fish-lsp
zns := $(BIN_DIR)/zns
jj := $(BIN_DIR)/jj
trash := $(BIN_DIR)/trash
rga := $(BIN_DIR)/rga
texlab := $(BIN_DIR)/texlab
tkey_verification := $(PACKAGES_DIR)/tkey_verification.rpm
tkey_ssh_agent := $(PACKAGES_DIR)/tkey_ssh_agent.rpm
tkey_sign := $(PACKAGES_DIR)/tkey_sign.rpm
opensnitch := $(PACKAGES_DIR)/opensnitch.rpm
opensnitch_ui := $(PACKAGES_DIR)/opensnitch_ui.rpm
stripe := $(PACKAGES_DIR)/stripe.rpm
tux-manager := $(PACKAGES_DIR)/tux-manager.rpm
ALL := $(btdu) $(fish-lsp) $(zns) $(jj) $(tkey_verification) $(tkey_ssh_agent) $(tkey_sign) $(opensnitch) $(opensnitch_ui) $(tux-manager) $(stripe) $(trash) $(rga) $(texlab)
LATEST_VERSION = $(shell mkosi summary --json | jq -r '.Images[] | select(.Image == "main") | .ImageVersion')
INSTALLED_VERSION = $(shell grep IMAGE_VERSION /etc/os-release | cut -d= -f2 | tr -d \")

.PHONY: build
build: deps
	mkosi build \
		--auto-bump \
		--cache-only never \
		--incremental no \
		--force \
		--distribution $(DISTRIBUTION) \
		--release $(DISTRIBUTION_RELEASE) \
		--extra-search-path ./systemd/build/mkosi.builddir/$(DISTRIBUTION)~$(DISTRIBUTION_RELEASE)~x86-64/ \
		--volatile-package-directory ./systemd/build/mkosi.builddir/$(DISTRIBUTION)~$(DISTRIBUTION_RELEASE)~x86-64/

.PHONY: deps
deps: $(PACKAGES_DIR) $(BIN_DIR) $(ALL)

.PHONY: clean
clean:
	rm -fv $(ALL)

$(BIN_DIR) $(PACKAGES_DIR):
	mkdir -p $@

$(btdu): $(MAKE_TMPDIR)/btdu
	echo 35b9bb752e6aa902b8281e92a5411b2f1cfb9fa251089adf909dc95efc011c48 $(MAKE_TMPDIR)/btdu | sha256sum --check
	cp $(MAKE_TMPDIR)/btdu $@
	chmod +x $@

$(MAKE_TMPDIR)/fish-lsp:
	wget https://github.com/ndonfris/fish-lsp/releases/download/v1.1.2/fish-lsp.standalone -O $(MAKE_TMPDIR)/fish-lsp

$(fish-lsp): $(MAKE_TMPDIR)/fish-lsp
	echo 948cd962a77cac437307e56be5f9b70737207949b623d470c3ffaefeb125f1fd $(MAKE_TMPDIR)/fish-lsp | sha256sum --check
	cp $(MAKE_TMPDIR)/fish-lsp $@
	chmod +x $@

$(MAKE_TMPDIR)/btdu:
	wget https://github.com/CyberShadow/btdu/releases/download/v0.6.0/btdu-static-x86_64 -O $(MAKE_TMPDIR)/btdu

$(jj): $(MAKE_TMPDIR)/jj.tar.gz
	echo 59e5588583ac82b623239929368c65b90735931c0f26b5a16c1f04d5bb97643d $(MAKE_TMPDIR)/jj.tar.gz | sha256sum --check
	tar -xzf $(MAKE_TMPDIR)/jj.tar.gz -C $(MAKE_TMPDIR) --one-top-level=jj_out --overwrite
	cp $(MAKE_TMPDIR)/jj_out/jj $@

$(MAKE_TMPDIR)/jj.tar.gz:
	wget https://github.com/jj-vcs/jj/releases/download/v0.43.0/jj-v0.43.0-x86_64-unknown-linux-musl.tar.gz -O $(MAKE_TMPDIR)/jj.tar.gz

$(zns): $(MAKE_TMPDIR)/zns.tar.gz
	echo e1f28d62564937be75edf1e51520f3c58865b0661ad5943c0872c91e149e6542 $(MAKE_TMPDIR)/zns.tar.gz | sha256sum --check
	tar -xzf $(MAKE_TMPDIR)/zns.tar.gz -C $(MAKE_TMPDIR) --one-top-level=zns_out --overwrite
	cp $(MAKE_TMPDIR)/zns_out/zns $@

$(MAKE_TMPDIR)/zns.tar.gz:
	wget https://github.com/znscli/zns/releases/download/v0.6.0/zns_0.6.0_linux_amd64.tar.gz -O $(MAKE_TMPDIR)/zns.tar.gz

$(tkey_verification): $(MAKE_TMPDIR)/tkey_verification.rpm
	echo ec4fbee3c7e893f2223678a13f865325c303cb8d28d172884e166c5709bca7d1 $(MAKE_TMPDIR)/tkey_verification.rpm | sha256sum --check
	cp $(MAKE_TMPDIR)/tkey_verification.rpm $@

$(MAKE_TMPDIR)/tkey_verification.rpm:
		wget https://github.com/tillitis/tkey-verification/releases/download/v1.0.0/tkey-verification_1.0.0_linux_amd64.rpm -O $(MAKE_TMPDIR)/tkey_verification.rpm

$(tkey_ssh_agent): $(MAKE_TMPDIR)/tkey_ssh_agent.rpm
	echo d7f03ff9f4510ef870a115103baff3d9fed31b9212ec5a9e1c1567a4bdf5f917 $(MAKE_TMPDIR)/tkey_ssh_agent.rpm | sha256sum --check
	cp $(MAKE_TMPDIR)/tkey_ssh_agent.rpm $@

$(MAKE_TMPDIR)/tkey_ssh_agent.rpm:
		wget https://github.com/tillitis/tkey-ssh-agent/releases/download/v1.0.0/tkey-ssh-agent_1.0.0_linux_amd64.rpm -O $(MAKE_TMPDIR)/tkey_ssh_agent.rpm

$(tkey_sign): $(MAKE_TMPDIR)/tkey_sign.rpm
	echo ee141ed35e0ebf455e01757bb04782ab9e56ce5069410be016643f77273aceb6 $(MAKE_TMPDIR)/tkey_sign.rpm | sha256sum --check
	cp $(MAKE_TMPDIR)/tkey_sign.rpm $@

$(MAKE_TMPDIR)/tkey_sign.rpm:
		wget https://github.com/tillitis/tkey-sign/releases/download/v1.0.1/tkey-sign_1.0.1_linux_amd64.rpm -O $(MAKE_TMPDIR)/tkey_sign.rpm

$(opensnitch): $(MAKE_TMPDIR)/opensnitch.rpm
	echo e06e9119daf764e56455b61c319e496274c0274bb53bb94a0ff1ab72967fea7d $(MAKE_TMPDIR)/opensnitch.rpm | sha256sum --check
	cp $(MAKE_TMPDIR)/opensnitch.rpm $@

$(MAKE_TMPDIR)/opensnitch.rpm:
		wget https://github.com/evilsocket/opensnitch/releases/download/v1.8.0/opensnitch-1.8.0-1.x86_64.rpm -O $(MAKE_TMPDIR)/opensnitch.rpm

$(opensnitch_ui): $(MAKE_TMPDIR)/opensnitch_ui.rpm
	echo e5527b6b0040f771cd5345d4917269f0fe98b6d06064bae15f4ab937e45b4a08 $(MAKE_TMPDIR)/opensnitch_ui.rpm | sha256sum --check
	cp $(MAKE_TMPDIR)/opensnitch_ui.rpm $@

$(MAKE_TMPDIR)/opensnitch_ui.rpm:
	wget https://github.com/evilsocket/opensnitch/releases/download/v1.8.0/opensnitch-ui-1.8.0-1.noarch.rpm -O $(MAKE_TMPDIR)/opensnitch_ui.rpm

$(tux-manager): $(MAKE_TMPDIR)/tux-manager.rpm
	echo 7458c0e4bedb3d23aa7f13e02672c113a2c7fa1a30b31c72241918303c6cf183 $(MAKE_TMPDIR)/tux-manager.rpm | sha256sum --check
	cp $(MAKE_TMPDIR)/tux-manager.rpm $@

$(MAKE_TMPDIR)/tux-manager.rpm:
	wget https://github.com/benapetr/TuxManager/releases/download/v1.0.8/tux-manager-1.0.8-1.fc44.x86_64.rpm -O $(MAKE_TMPDIR)/tux-manager.rpm

$(stripe): $(MAKE_TMPDIR)/stripe.rpm
	echo d79e6e151ba71aa7e12eaf1375a6a6c365300e8e59455275b1f9ac820e818641 $(MAKE_TMPDIR)/stripe.rpm | sha256sum --check
	cp $(MAKE_TMPDIR)/stripe.rpm $@

$(MAKE_TMPDIR)/stripe.rpm:
	wget https://github.com/stripe/stripe-cli/releases/download/v1.35.1/stripe_1.35.1_linux_amd64.rpm -O $(MAKE_TMPDIR)/stripe.rpm

$(trash): $(MAKE_TMPDIR)/trashy.tar.gz
	echo a122c8994c6884629c0157fe9d375c9a156a14b236ccbb1aee28b08c3fa59a13 $(MAKE_TMPDIR)/trashy.tar.gz | sha256sum --check
	tar -xzf $(MAKE_TMPDIR)/trashy.tar.gz -C $(MAKE_TMPDIR) --one-top-level=trashy_out --overwrite
	cp $(MAKE_TMPDIR)/trashy_out/trash $@

$(MAKE_TMPDIR)/trashy.tar.gz:
	wget https://github.com/oberblastmeister/trashy/releases/download/v2.0.0/trash-x86_64-unknown-linux-gnu.tar.gz -O $(MAKE_TMPDIR)/trashy.tar.gz

$(rga): $(MAKE_TMPDIR)/rga.tar.gz
	echo a969c25b182ac84aa672518313b5f741091decf7d93d03a020bcfe517b9ff4e8 $(MAKE_TMPDIR)/rga.tar.gz | sha256sum --check
	tar -xzf $(MAKE_TMPDIR)/rga.tar.gz -C $(MAKE_TMPDIR) --one-top-level=rga_out --overwrite
	cp $(MAKE_TMPDIR)/rga_out/*/rga{,-fzf,-fzf-open,-preproc} $(BIN_DIR)

$(MAKE_TMPDIR)/rga.tar.gz:
	wget https://github.com/phiresky/ripgrep-all/releases/download/v0.10.10/ripgrep_all-v0.10.10-x86_64-unknown-linux-musl.tar.gz -O $(MAKE_TMPDIR)/rga.tar.gz

$(texlab): $(MAKE_TMPDIR)/texlab.tar.gz
	echo 8697bd5e479d4584b14b7eed5c320c80ec4e1d91ebefbb6801e6bf38e9971300 $(MAKE_TMPDIR)/texlab.tar.gz | sha256sum --check
	tar -xzf $(MAKE_TMPDIR)/texlab.tar.gz -C $(MAKE_TMPDIR)
	cp $(MAKE_TMPDIR)/texlab $(BIN_DIR)

$(MAKE_TMPDIR)/texlab.tar.gz:
	wget https://github.com/latex-lsp/texlab/releases/download/v5.26.0/texlab-x86_64-linux.tar.gz -O $(MAKE_TMPDIR)/texlab.tar.gz

mkosi.crt:
	ln -s ~/Vaults/particleos_keys/sbctl/var/keys/db/db.pem mkosi.crt

mkosi.key:
	ln -s ~/Vaults/particleos_keys/sbctl/var/keys/db/db.key mkosi.key

.PHONY: systemd
systemd:
	sh -c 'cd systemd && mkosi -t none -f --distribution $(DISTRIBUTION) --release $(DISTRIBUTION_RELEASE) --tools-tree-release 44'

.PHONY: sysupdate
sysupdate:
	mkosi sysupdate -- update

.PHONY: diff_manifest
diff_manifest:
	sh -c 'diff --color=always -u /usr/lib/mkosi/.manifest mkosi.output/ParticleOS_$(LATEST_VERSION)_x86-64.manifest; test $$? -le 1'
