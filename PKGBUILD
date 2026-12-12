# Maintainer: Roberto Flores <25asab015@ujmd.edu.sv>

pkgname=kaku-herdr
pkgver=0.1.1
pkgrel=1
pkgdesc='Suite Kaku para Herdr App: mods pinneados, shims Linux, atajos y aplicador SSoT'
arch=('any')
url='https://github.com/kaku-app/kaku-herdr'
license=('MIT')
options=('!debug')
depends=('bash' 'jq' 'rsync' 'herdr-app')
optdepends=(
  'wl-clipboard: portapapeles Wayland para shim pbcopy'
  'libnotify: notificaciones Linux para shim osascript'
  'nodejs: requerido por el mod herdr-pilot (Node >= 22.5)'
  'curl: requerido para instalar/actualizar Plannotator'
  'github-cli: consulta rápida de versión de Plannotator'
)
makedepends=('make' 'rsync')

_inbox_rev='1c141cb9d32c831b613e0d7becc815a2b1415606'
_mentions_rev='3c7f1101b51653703ce64dd71b3f98bbcfa7cc43'
_chats_rev='52de1f61f6715fe6f941e1c35b46278af8ede311'
_pilot_rev='146de97c69370bb4b50002aa392c1933bab97aa7'

source=(
  "${pkgname}-${pkgver}.tar.gz::${url}/archive/refs/tags/v${pkgver}.tar.gz"
  "herdr-inbox-${_inbox_rev}.tar.gz::https://github.com/kaku-app/herdr-inbox/archive/${_inbox_rev}.tar.gz"
  "herdr-mentions-${_mentions_rev}.tar.gz::https://github.com/kaku-app/herdr-mentions/archive/${_mentions_rev}.tar.gz"
  "herdr-chats-${_chats_rev}.tar.gz::https://github.com/kaku-app/herdr-chats/archive/${_chats_rev}.tar.gz"
  "herdr-pilot-${_pilot_rev}.tar.gz::https://github.com/kaku-app/herdr-pilot/archive/${_pilot_rev}.tar.gz"
)
sha256sums=('00af87d5ffc22d96f8b557d5a2ef95381f1a7dec816b07a2cfe40eaaf0a0a051'
            '5a4b8731dcffbaabef8c0952fb202a9385b4b6af5feed996c6f05a55b8a1b848'
            'b1bfe7e2c56c4c01316e9eb5c0d9cdc8f14cc903d7c315be55175c20abbe7139'
            'fad2b54cab71a87a2de4788a099b3c60cc03be47fd46f0b73eab4e7fc7aaf210'
            '13330c7685b3b349d4a2bc41af7ce8db2d4aeb0e2fc15b4bce4eaa70431e4e67')

prepare() {
  rm -rf "${srcdir}/mods"
  mkdir -p "${srcdir}/mods"
  ln -snf "${srcdir}/herdr-inbox-${_inbox_rev}" "${srcdir}/mods/herdr-inbox"
  ln -snf "${srcdir}/herdr-mentions-${_mentions_rev}" "${srcdir}/mods/herdr-mentions"
  ln -snf "${srcdir}/herdr-chats-${_chats_rev}" "${srcdir}/mods/herdr-chats"
  ln -snf "${srcdir}/herdr-pilot-${_pilot_rev}" "${srcdir}/mods/herdr-pilot"
}

package() {
  local source_dir="${srcdir}/${pkgname}-${pkgver}"

  make -C "${source_dir}" DESTDIR="${pkgdir}" PREFIX=/usr MODS_DIR="${srcdir}/mods" install
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
