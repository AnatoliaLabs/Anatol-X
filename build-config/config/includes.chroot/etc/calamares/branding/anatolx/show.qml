/* Anatol-X Calamares Kurulum Slayt Gösterisi / Installation Slideshow (TR & EN)
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

import QtQuick 2.5
import calamares.slideshow 1.0

Presentation
{
    id: presentation

    property bool isTurkish: Qt.locale().name.toLowerCase().indexOf("tr") === 0

    property var slideData: [
        {
            badgeTr: "ANATOL-X LINUX 1.0",
            badgeEn: "ANATOL-X LINUX 1.0",
            titleTr: "Kayanın Sağlamlığı, Plasma'nın Gücü, Tam Kontrol.",
            titleEn: "Rock-Solid Foundation, Plasma Power, Total Control.",
            bodyTr: "Debian 13 Trixie kararlılığı üzerine inşa edilen Anatol-X; sıfır şişkinlik (bloat), sıfır telemetri ve tam kullanıcı egemenliği ilkesiyle günlük kullanım, yazılım geliştirme ve oyun için tasarlandı.",
            bodyEn: "Built upon Debian 13 Trixie stability, Anatol-X delivers zero bloat, zero telemetry, and complete user sovereignty—crafted for daily computing, development, and gaming.",
            accent: "#00d2ff"
        },
        {
            badgeTr: "ANATOL ADAPTIVE CONTEXTS",
            badgeEn: "ANATOL ADAPTIVE CONTEXTS",
            titleTr: "Tek Tıkla İş Akışınıza Uyum Sağlayan 5 Akıllı Mod",
            titleEn: "5 Intelligent Modes Tailored to Your Workflow",
            bodyTr: "İş & Geliştirici, Oyun & Performans, Yaratıcı & Medya, Odak & Minimal ve Pil & Eco modları; güç profilini, arka plan servislerini, bildirimleri ve Flatpak izinlerini şeffaf biçimde optimize eder.",
            bodyEn: "Work & Dev, Game & Performance, Creative & Media, Focus & Minimal, and Battery & Eco modes transparently tune power profiles, background services, notifications, and Flatpak permissions.",
            accent: "#ff2a5f"
        },
        {
            badgeTr: "BTRFS + TIMESHIFT + GRUB-BTRFS",
            badgeEn: "BTRFS + TIMESHIFT + GRUB-BTRFS",
            titleTr: "Kırılmaz Sistem: Anlık Görüntü ve Önyüklemede Geri Dönüş",
            titleEn: "Unbreakable System: Instant Snapshots & Boot Rollback",
            bodyTr: "Btrfs zstd sıkıştırmalı dosya sistemi ve AX-Center entegrasyonu sayesinde sistem güncellemelerinden önce otomatik yedek alınır. Sorun yaşarsanız doğrudan GRUB açılış menüsünden önceki duruma dönebilirsiniz.",
            bodyEn: "With zstd-compressed Btrfs and AX-Center integration, pre-update snapshots are created automatically. If anything goes wrong, roll back directly from the GRUB boot menu in seconds.",
            accent: "#00d2ff"
        },
        {
            badgeTr: "AX-CENTER & HİBRİT MAĞAZA",
            badgeEn: "AX-CENTER & HYBRID STORE",
            titleTr: "Donanım Sürücü Asistanı ve Özgür Paket Seçimi",
            titleEn: "Hardware Driver Assistant & Hybrid Package Choice",
            bodyTr: "AX-Center ekran kartınızı ve Secure Boot durumunu algılayarak doğru sürücüyü önerir. Debian Kararlı depoları, Nala ve Flathub birinci sınıf entegredir — zorunlu Snap paketleri asla bulunmaz.",
            bodyEn: "AX-Center detects your GPU and Secure Boot state to recommend the right drivers. Debian Stable repositories, Nala, and Flathub work seamlessly together—with zero forced Snap packages.",
            accent: "#7aa2f7"
        },
        {
            badgeTr: "SAF HESAPLAMA • SIFIR TELEMETRİ",
            badgeEn: "PURE COMPUTING • ZERO TELEMETRY",
            titleTr: "KDE Plasma 6, Wayland & PipeWire ile Modern Deneyim",
            titleEn: "Modern Desktop with KDE Plasma 6, Wayland & PipeWire",
            bodyTr: "Varsayılan Wayland (ve isteğe bağlı X11) oturumu, PipeWire düşük gecikmeli ses mimarisi, ZRAM bellek sıkıştırma ve Anatolium tarayıcı ile sisteminiz ilk açılıştan itibaren hızlı, sessiz ve tamamen sizindir.",
            bodyEn: "Featuring KDE Plasma 6 on Wayland (with X11 session option), low-latency PipeWire audio, ZRAM memory compression, and Anatolium browser—fast, quiet, and 100% yours from first boot.",
            accent: "#bb9af7"
        }
    ]

    function currentEntry() {
        var idx = presentation.currentSlide;
        if (idx < 0 || idx >= presentation.slideData.length) {
            idx = 0;
        }
        return presentation.slideData[idx];
    }

    function onActivate() {
        presentation.currentSlide = 0;
        advanceTimer.running = true;
    }

    function onLeave() {
        advanceTimer.running = false;
    }

    Timer {
        id: advanceTimer
        interval: 9000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    Rectangle {
        anchors.fill: parent
        color: "#0b0e14"

        Rectangle {
            width: parent.width * 0.55
            height: 2
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            color: presentation.currentEntry().accent
            opacity: 0.8
        }

        // TR / EN dil degistirme dugmesi
        Rectangle {
            z: 10
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.margins: 16
            width: 84
            height: 28
            radius: 14
            color: "#161925"
            border.color: "#293042"
            border.width: 1

            Text {
                anchors.centerIn: parent
                text: presentation.isTurkish ? "TR  |  EN" : "EN  |  TR"
                color: "#c0caf5"
                font.pixelSize: 11
                font.bold: true
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: presentation.isTurkish = !presentation.isTurkish
            }
        }

        // Alt slayt gostergesi noktalari
        Row {
            z: 10
            spacing: 8
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: 18

            Repeater {
                model: presentation.slideData.length
                Rectangle {
                    width: index === presentation.currentSlide ? 24 : 8
                    height: 8
                    radius: 4
                    color: index === presentation.currentSlide
                           ? presentation.currentEntry().accent
                           : "#293042"
                }
            }
        }

        // Ortak slayt icerigi (aktif slayta gore guncellenir)
        Column {
            width: Math.min(parent.width - 80, 680)
            anchors.centerIn: parent
            spacing: 16

            Image {
                source: "logo.png"
                width: 76
                height: 76
                fillMode: Image.PreserveAspectFit
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                width: badgeLabel.implicitWidth + 24
                height: 26
                radius: 13
                color: "#161925"
                border.color: presentation.currentEntry().accent
                border.width: 1

                Text {
                    id: badgeLabel
                    anchors.centerIn: parent
                    text: presentation.isTurkish
                          ? presentation.currentEntry().badgeTr
                          : presentation.currentEntry().badgeEn
                    color: presentation.currentEntry().accent
                    font.pixelSize: 11
                    font.bold: true
                    font.letterSpacing: 1.2
                }
            }

            Text {
                width: parent.width
                text: presentation.isTurkish
                      ? presentation.currentEntry().titleTr
                      : presentation.currentEntry().titleEn
                color: "#ffffff"
                font.pixelSize: 22
                font.bold: true
                wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter
            }

            Text {
                width: parent.width
                text: presentation.isTurkish
                      ? presentation.currentEntry().bodyTr
                      : presentation.currentEntry().bodyEn
                color: "#a9b1d6"
                font.pixelSize: 14
                lineHeight: 1.35
                wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }

    // Presentation.qml Component.onCompleted dogrudan Slide cocuklarini sayar
    Slide {}
    Slide {}
    Slide {}
    Slide {}
    Slide {}
}
