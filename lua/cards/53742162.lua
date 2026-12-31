-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53742162, "Icejade Erosion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 face-up card your opponent controls; destroy 1 \"Icejade\" monster you control, and if you do, negate the targeted card's effects until the end of this turn. If a face-up WATER monster you control leaves the field by an opponent's card, except by being destroyed (and except during the",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "icejade" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
