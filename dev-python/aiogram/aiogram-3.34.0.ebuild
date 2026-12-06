# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1 pypi

DESCRIPTION="Asynchronous framework for Telegram Bot API"
HOMEPAGE="https://github.com/aiogram/aiogram"

LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64 ~arm64"
IUSE="docs i18n fast proxy redis"
RESTRICT="test"

RDEPEND="
	>=dev-python/magic-filter-1.0.12[${PYTHON_USEDEP}] <dev-python/magic-filter-1.1
	>=dev-python/aiohttp-3.9.0[${PYTHON_USEDEP}] <dev-python/aiohttp-3.15
	>=dev-python/pydantic-2.8.0[${PYTHON_USEDEP}] <dev-python/pydantic-2.15
	>=dev-python/aiofiles-23.2.1[${PYTHON_USEDEP}]
	>=dev-python/certifi-2023.7.22[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.12.1[${PYTHON_USEDEP}]

	fast? (
		>=dev-python/uvloop-0.21.0[${PYTHON_USEDEP}]
		>=dev-python/aiodns-4.0.0[${PYTHON_USEDEP}]
	)
	i18n? ( >=dev-python/babel-2.13.0[${PYTHON_USEDEP}] )
	proxy? ( >=dev-python/aiohttp-socks-0.10.1[${PYTHON_USEDEP}] <dev-python/aiohttp-socks-1.12.0 )
	redis? ( >=dev-python/redis-6.2.0[${PYTHON_USEDEP}]
		dev-python/hiredis[${PYTHON_USEDEP}] )
	docs? (
		dev-python/sphinx
		dev-python/furo
		dev-python/sphinx-prompt
		dev-python/towncrier
		dev-python/pymdown-extensions
		dev-python/pygments
	)"
DEPEND="${RDEPEND}"

#BDEPEND="
#	test? (
#		dev-python/redis[${PYTHON_USEDEP}]
#		dev-python/magic-filter[${PYTHON_USEDEP}]
#		dev-python/aiofiles[${PYTHON_USEDEP}]
#		dev-python/aiohttp[${PYTHON_USEDEP}]
#		dev-python/aresponses[${PYTHON_USEDEP}]
#		dev-python/aiohttp-socks[${PYTHON_USEDEP}]
#		dev-python/pytest-lazy-fixture
#	)
#"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"

# RuntimeError: Found locale 'en' but this language is not compiled!
#distutils_enable_tests pytest
