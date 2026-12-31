-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23282832, "Over Limit", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Pay 500 Life Points. Special Summon from both players' Graveyards as many Normal Monsters as possible with 1000 or less ATK that were destroyed by battle this turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atkMax = 1000 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
