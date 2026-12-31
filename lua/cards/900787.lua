-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(900787, "Dragunity Knight - Gae Bulg", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks or is attacked, during the Damage Step you can remove from play 1 (only) Winged Beast-Type monster from your Graveyard, to have this card gain the ATK of that monster until the End Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
