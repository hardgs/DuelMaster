-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27012717, "Fierce Tiger Monghu", function(c)
  c:continuous{
    range = { "monster" },
    description = "All other monsters on the field lose 500 ATK.",
    stat = { atk = -500 },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can destroy all monsters on the field with less ATK than this card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
