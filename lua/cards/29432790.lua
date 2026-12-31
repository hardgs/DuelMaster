-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29432790, "Rage with Eyes of Blue", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Banish this card, and as many cards as possible from your hand, field, and GY, face-down, and if you do, Special Summon up to 3 copies of \"Blue-Eyes White Dragon\" from your Deck. You cannot Normal or Special Summon monsters the turn you activate this card, except \"Blue-Eyes White Dragon\".",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "blue-eyes white dragon" }, race = "Dragon", kind = "monster" }, n = { min = 3, max = 3 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "blue-eyes white dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
