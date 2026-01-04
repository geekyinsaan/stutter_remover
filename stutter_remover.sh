#!/bin/bash
echo "ｇｅｅｋｙｉｎｓａａｎ"
mkdir -p ~/.config/wireplumber/wireplumber.conf.d/
touch 50-alsa-config.conf
echo "monitor.alsa.rules = [" > ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "  {" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "    matches = [" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "      # This matches the value of the 'node.name' property of the node." >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "      {" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "        node.name = "~alsa_output.*"" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "      }" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "    ]" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "    actions = {" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "      # Apply all the desired node specific settings here." >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "      update-props = {" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "        api.alsa.period-size   = 1024" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "        api.alsa.headroom      = 8192" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "      }" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "    }" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "  }" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf
echo "]" >> ~/.config/wireplumber/wireplumber.conf.d/50-alsa-config.conf

echo "Done!"
systemctl --user restart wireplumber pipewire pipewire-pulse
