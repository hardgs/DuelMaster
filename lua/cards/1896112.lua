-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1896112, "Dimension Explosion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Return 1 face-up Fusion Monster you control to the Extra Deck. Both players select up to 2 of their monsters that are removed from play, and Special Summon them.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", isFusion = true, faceUp = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
