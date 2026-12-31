-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46001505, "Champion's Pulse", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} During your opponent's Battle Phase: Your opponent gains 1000 LP, then end the Battle Phase.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When your opponent activates a monster effect while they control more cards than" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck", "grave" }, filter = { names = { "red dragon archfiend", "hot red dragon archfiend" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
