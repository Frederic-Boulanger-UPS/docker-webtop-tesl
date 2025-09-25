release="2024-06"
eclipsename="Eclipse_Modeling_TESL_${release}"
arch=$(uname -m)
if [ "$arch" = "arm64" -o "$arch" = "aarch64" ]
then
  # For computers with ARM chips
  eclipsetgz="eclipse-modeling-${release}-R-linux-gtk-aarch64.tar.gz"
else
  # For computers with Intel chips
  eclipsetgz="eclipse-modeling-${release}-R-linux-gtk-x86_64.tar.gz"
fi
mirror="https://archive.eclipse.org/technology/epp/downloads/release/${release}/R/"

echo "Downloading ${eclipsetgz} ..."
# wget "${mirror}${eclipsetgz}" ; \
curl --remote-name "${mirror}${eclipsetgz}" ; \

echo "Moving eclipse to /usr/local/ ..."
tar zxf ${eclipsetgz} && rm ${eclipsetgz} ; \
mv eclipse /usr/local/${eclipsename} ; \

eclipsebin=/usr/local/${eclipsename}/eclipse

# Install TESL feature
echo "Installing TESL feature (fr.supelec.tesl.feature.feature.group)"
${eclipsebin} \
		-nosplash \
		-application org.eclipse.equinox.p2.director \
		-repository https://wdi.centralesupelec.fr/tesl-update-site \
		-installIU "fr.supelec.tesl.feature.feature.group"

(
printf "[Desktop Entry]\n"
printf "Version=1.0\n"
printf "Name=Eclipse_TESL\n"
printf "GenericName=Integrated Development Environment\n"
printf "Exec=${eclipsebin} %%F\n"
printf "StartupNotify=true\n"
printf "Terminal=false\n"
printf "Icon=/usr/local/${eclipsename}/icon.xpm\n"
printf "Type=Application\n"
printf "Categories=Development;IDE;\n"
printf "MimeType=text/text;\n"
) > /usr/share/applications/Eclipse_TESL.desktop

echo "Done."

