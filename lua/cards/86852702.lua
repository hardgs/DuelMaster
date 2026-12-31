-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86852702, "Machina Redeployment", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Discard 1 card; add 2 \"Machina\" monsters with different names from each other fr", "Discard 1 \"Machina\" card; add 2 \"Machina\" cards with different names from each o" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "discard", n = 1, filter = {} })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "machina" }, kind = "monster" }, n = { min = 2, max = 2 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "discard", n = 1, filter = { names = { "machina" } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "machina" } }, n = { min = 2, max = 2 } }, reveal = true })
      end
    end,
  }
end)
