-- Allwinner H2+, H3 and H5 boards have HDMI and the line out on two sound cards, and WirePlumber ranks the first
-- output of every card the same. Rank HDMI above the line out, so sound follows the monitor when one is there.
-- WirePlumber 0.4 (Debian 12, Ubuntu 24.04); 60-libre-computer-hdmi.conf is the same rule for 0.5 and later.
table.insert (alsa_monitor.rules, {
  matches = {
    {
      { "node.name", "matches", "alsa_output.*" },
      { "alsa.card_name", "equals", "allwinner-hdmi" },
      { "alsa.long_card_name", "matches", "libre_computer-*" },
    },
  },
  apply_properties = {
    ["priority.driver"] = 1100,
    ["priority.session"] = 1100,
  },
})
