-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11411223, "Number 10: Illumiknight", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card; send 1 card from your hand to the Graveyard, and if you do, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
