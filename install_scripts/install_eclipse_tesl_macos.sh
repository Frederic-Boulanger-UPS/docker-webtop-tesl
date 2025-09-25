eclipseversion="2024-06"
eclipsename="Eclipse_Modeling_TESL_${eclipseversion}"
platform="macosx-cocoa"
arch=$(uname -m)
if [ "$arch" = "arm64" -o "$arch" = "aarch64" ]
then
	# For Macs with Apple silicon (M1, M2)
	eclipsedmg="eclipse-modeling-${eclipseversion}-R-${platform}-aarch64.dmg"
else
	# For Macs with Intel silicon
	eclipsedmg="eclipse-modeling-${eclipseversion}-R-${platform}-x86_64.dmg"
fi
mirror="https://archive.eclipse.org/technology/epp/downloads/release/${eclipseversion}/R/"

echo "Downloading ${mirror}${eclipsedmg} ..."
curl --remote-name "${mirror}${eclipsedmg}"

echo "Moving eclipse to /Applications ..."
diskutil image attach "$eclipsedmg" || diskutil mount  "$eclipsedmg"
cp -r /Volumes/Eclipse/Eclipse.app /Applications/${eclipsename}.app
diskutil unmount /Volumes/Eclipse
rm "${eclipsedmg}"

eclipsebin="/Applications/${eclipsename}.app/Contents/MacOS/eclipse"

# Install TESL feature
echo "Installing TESL feature (fr.supelec.tesl.feature.feature.group)"
${eclipsebin} \
		-nosplash \
		-application org.eclipse.equinox.p2.director \
		-repository https://wdi.centralesupelec.fr/tesl-update-site \
		-installIU "fr.supelec.tesl.feature.feature.group"
