# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

USE_RUBY="ruby33 ruby34"

RUBY_FAKEGEM_GEMSPEC="aspose_words_cloud.gemspec"
RUBY_FAKEGEM_RECIPE_TEST="none"

inherit ruby-fakegem

# faraday 2 port is only on master, the 26.12 gem still requires faraday 1
COMMIT="098ee9aa2758319d1aaee234b50991dd5af8fb2a"

DESCRIPTION="Ruby SDK for Aspose.Words Cloud REST API"
HOMEPAGE="
	https://products.aspose.cloud/words/family/
	https://github.com/aspose-words-cloud/aspose-words-cloud-ruby
"
SRC_URI="https://github.com/aspose-words-cloud/aspose-words-cloud-ruby/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
RUBY_S="*-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

ruby_add_rdepend "
	>=dev-ruby/faraday-2.14:2
	>=dev-ruby/faraday-multipart-1.2
	>=dev-ruby/marcel-1.0.0
	dev-ruby/base64
	>=dev-ruby/logger-1.6.0
"
