-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4335427, "Sophia, Goddess of Rebirth", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "When this card is Special Summoned: Banish all other cards from both players' hands, fields, and Graveyards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
