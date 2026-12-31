-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8078366, "Atlantean Attack Squad", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 800 ATK while you control a face-up Fish, Sea Serpent, or Aqua-Type monster other than this card.",
    stat = { atk = 800 },
  }
end)
