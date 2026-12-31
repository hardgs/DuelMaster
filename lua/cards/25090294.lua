-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25090294, "Rose Bud", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 1 \"Elemental HERO Knospe\"; Special Summon 1 \"Elemental HERO Poison Rose\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "elemental hero poison rose" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
