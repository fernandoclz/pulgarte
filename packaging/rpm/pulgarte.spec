Name:           pulgarte
Version:        1.0
Release:        1%{?dist}
Summary:        Pulgarte: el grosor del trazo sigue al tamaño del dedo
License:        MIT
URL:            https://github.com/fernandoclz/pulgarte
BuildArch:      noarch
Source0:        index.html
Source1:        pulgarte
Source2:        pulgarte.desktop
Source3:        pulgarte.svg
Obsoletes:      paint < 1.0-2
Obsoletes:      easypaint < 1.0-2
Recommends:     (brave-browser or chromium or google-chrome-stable)

%description
Aplicación de dibujo para pantallas táctiles. El grosor del trazo depende del
tamaño de contacto del dedo, de la presión del lápiz o de la velocidad.
Se abre como ventana de aplicación de un navegador basado en Chromium.

%prep

%build

%install
install -Dm644 %{SOURCE0} %{buildroot}%{_datadir}/pulgarte/index.html
install -Dm755 %{SOURCE1} %{buildroot}%{_bindir}/pulgarte
install -Dm644 %{SOURCE2} %{buildroot}%{_datadir}/applications/pulgarte.desktop
install -Dm644 %{SOURCE3} %{buildroot}%{_datadir}/icons/hicolor/scalable/apps/pulgarte.svg

%files
%{_bindir}/pulgarte
%{_datadir}/pulgarte/
%{_datadir}/applications/pulgarte.desktop
%{_datadir}/icons/hicolor/scalable/apps/pulgarte.svg

%changelog
* Mon Dec 14 2026 Fernando Chang Liu Zhang <fernandoclz@users.noreply.github.com> - 1.0-1
- Primera versión
