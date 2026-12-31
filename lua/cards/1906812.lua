-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1906812, "Sprind the Irondash Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can move this card you control to another of your Main Monster Zones, then you can destroy all other face-up cards in this card's column.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { faceUp = true, excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
