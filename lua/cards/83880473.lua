-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83880473, "War Rock Spirit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Battle Phase: Target 1 \"War Rock\" monster in your GY, then activate 1 of these effects; \u{25cf} Special Summon that target in Attack Position, but for the rest of this turn, its effects are negated, also it cannot attack directly.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "war rock" }, race = "Rock", kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon that target in Defense Position, also the first time each \"War Ro" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
      end
    end,
  }
end)
