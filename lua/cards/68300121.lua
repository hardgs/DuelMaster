-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68300121, "Magikey Spirit - Vepartu", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    description = "If this card is Xyz Summoned: You can detach 1 material from this card; add 1 Level 4 or higher Normal Monster from your Deck or GY to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "At the start of the Damage Step, if this card battles an opponent's monster with" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
