#!/usr/bin/env bash
# =============================================================================
# install_fedora_backgrounds.sh
# Instalează wallpaper-urile oficiale Fedora (f21–f44, toate DE-urile)
# =============================================================================

set -euo pipefail

# --- Configurare -------------------------------------------------------------
FIRST_RELEASE=21
LAST_RELEASE=44

# Desktop environments (sufixe pachet)
DESKTOP_ENVS=(gnome kde mate xfce)

# Pachete cu nume vechi (înainte de convenția fNN-)
LEGACY_PACKAGES=(
    fedorainfinity-backgrounds
    desktop-backgrounds-waves
    solar-backgrounds
    leonidas-backgrounds-lion
    constantine-backgrounds
    goddard-backgrounds-gnome
    laughlin-backgrounds-extras-gnome
    laughlin-backgrounds-gnome
    lovelock-backgrounds-gnome
    lovelock-backgrounds-stripes-gnome
    verne-backgrounds-extras-gnome
    verne-backgrounds-gnome
    beefy-miracle-backgrounds-gnome
    spherical-cow-backgrounds-extras-gnome
    spherical-cow-backgrounds-gnome
    schroedinger-cat-backgrounds-extras-gnome
    schroedinger-cat-backgrounds-gnome
    schroedinger-cat-backgrounds-kde
    heisenbug-backgrounds-extras-gnome
    heisenbug-backgrounds-gnome
)

# --- Generare listă pachete --------------------------------------------------
packages=()

for de in "${DESKTOP_ENVS[@]}"; do
    for ((rel = FIRST_RELEASE; rel <= LAST_RELEASE; rel++)); do
        packages+=("f${rel}-backgrounds-${de}")
        # Varianta -extras- (disponibilă doar pentru gnome și câteva altele)
        if [[ "$de" == "gnome" ]]; then
            packages+=("f${rel}-backgrounds-extras-gnome")
        fi
    done
done

# Adaugă pachetele legacy
packages+=("${LEGACY_PACKAGES[@]}")

# --- Instalare ---------------------------------------------------------------
echo "================================================================="
echo " Instalare wallpaper-uri Fedora (f${FIRST_RELEASE}–f${LAST_RELEASE})"
echo " Total pachete: ${#packages[@]}"
echo "================================================================="

# dnf ignoră automat pachetele inexistente cu --skip-unavailable
sudo dnf install --skip-unavailable -y "${packages[@]}"

echo ""
echo "✓ Gata! Wallpaper-urile au fost instalate."
