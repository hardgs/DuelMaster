-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82301904, "Chaos Emperor Dragon - Envoy of the End", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can pay 1000 LP; send as many cards in both players' hands and on the field as possible to the GY, then inflict 300 damage to your opponent for each card sent to the opponent's GY by this effect.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
