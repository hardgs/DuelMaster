-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40991587, "The Lady in Wight", function(c)
  c:continuous{
    range = { "monster" },
    description = "Face-up Level 3 or lower Zombie-Type monsters on the field, except \"The Lady in Wight\", cannot be destroyed by battle and are unaffected by Spell/Trap effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ names = { "the lady in wight" }, race = "Zombie", kind = "monster", levelMax = 3, faceUp = true }, t, g) end,
  }
end)
