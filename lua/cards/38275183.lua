-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38275183, "Spell Shield Type-8", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When a Spell Card is activated that targets exactly 1 monster on the field: Nega", "When a Spell Card is activated: Send 1 Spell Card from your hand to the Graveyar" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "negate", destroy = true })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "negate", destroy = true })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
