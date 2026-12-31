-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83533296, "Salamangreat Charge", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} Target 3 of your FIRE monsters that are banished and/or in your GY; shuffle 2 of the 3 into the Deck, and if you do, Special Summon the remaining monster, but for the rest of this turn, its effects are negated, also it cannot attack.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If you control a FIRE Ritual, Fusion, Synchro, Xyz, or Link Monster(s) whose cur" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
