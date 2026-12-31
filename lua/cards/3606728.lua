-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3606728, "Gagaga Girl", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can target 1 \"Gagaga Magician\" you control; this card's Level becomes the Level of that monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "gagaga magician" } } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "When it is Xyz Summoned: You can target 1 Special Summoned monster your opponent" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", value = 0 })
      end
    end,
  }
end)
