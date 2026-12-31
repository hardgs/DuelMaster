-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88820235, "Elemental HERO Shining Phoenix Enforcer", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each \"Elemental HERO\" card in your Graveyard.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "elemental hero" } } }, g) end },
  }
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
