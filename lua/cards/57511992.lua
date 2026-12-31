-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57511992, "Yorishiro of the Aqua", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 WATER monster in your GY; apply 1 of these effects, also you cannot Special Summon monsters for the rest of this turn, except WATER monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { attribute = "WATER", kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "(Only if the target has a Level) until the End Phase, this card's Level, also it", "(Only if \"Umi\" is on the field), Special Summon that monster in Defense Position" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
