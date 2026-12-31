-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14532163, "Lightning Storm", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no face-up cards: Activate 1 of these effects; \u{25cf} Destroy all Attack Position monsters your opponent controls.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy all Spells and Traps your opponent controls." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
