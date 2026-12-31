-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73275815, "Link Hole", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Link-4 or higher monster: Destroy monsters your opponent controls, up to the number of Link-3 or higher monsters you control.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
