-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33541430, "Flower Cardian Moonflowerviewing", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can draw 1 card, and if you do, show it, then, if it is a \"Flower Cardian\" monster, you can Special Summon it, ignoring its Summoning conditions, and it can attack directly this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
