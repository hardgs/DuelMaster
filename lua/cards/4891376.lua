-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4891376, "Zalen the Shackled Dragon", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a card or effect is activated in response to another card or effect activation (Quick Effect): You can activate 1 of these effects; \u{25cf} Negate the first effect, and if you do, destroy that card.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Negate the second effect, and if you do, destroy that card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
