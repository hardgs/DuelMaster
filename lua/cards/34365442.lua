-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34365442, "Evil\u{2605}Twin GG EZ", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 \"Ki-sikil\" monster or 1 \"Lil-la\" monster, then activate 1 of the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "You can target 1 \"Ki-sikil\" monster or 1 \"Lil-la\" monster you control; it gains ", "When a card or effect is activated that would destroy a card(s) on the field: Yo" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
