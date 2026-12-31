-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5329790, "Protocol Gardna", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent's monsters cannot target monsters this card points to for attacks. The first time this card would be destroyed by battle each turn, it is not destroyed, and you take no battle damage from that battle.",
  }
end)
