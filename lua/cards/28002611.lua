-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28002611, "Gadget Hauler", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, you can send any number of \"Morphtronic\" monsters from your hand to the Graveyard to have this card gain 800 ATK for each.",
    stat = { atk = 800 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "morphtronic" }, kind = "monster" }, t, g) end,
  }
end)
