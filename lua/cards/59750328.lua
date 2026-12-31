-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59750328, "Card of Demise", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase of this turn, send your entire hand to the GY. You cannot Special Summon during the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
