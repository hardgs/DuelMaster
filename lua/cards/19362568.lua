-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19362568, "Icy Breeze Refrain", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 \"Windwitch\" monster in your GY; Special Summon it in Defense Position.", "When your opponent activates a card or effect in response to your \"Windwitch\" mo" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "cards", n = { min = 1, max = 99, all = true } }, pos = "defense" })
      end
    end,
  }
end)
