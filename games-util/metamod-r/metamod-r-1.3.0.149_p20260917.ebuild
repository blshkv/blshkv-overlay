# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

GITHUB_REPOSITORY="rehlds/Metamod-R"
GITHUB_COMMIT="56590c5c70fa95775051888b7fe0a4e285856ebb"
inherit github-archive cmake

DESCRIPTION="Improved plugin management and compatibility on modern HLDS-based servers"
LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~x86"

src_install() {
	insinto /opt/Steam/metamod/
	doins "${BUILD_DIR}"/metamod/metamod_i386.so
}
