-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95401059, "Shaddoll Zefracore", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "pendulum_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Pendulum Summoned or sent to the GY: You can target 1 \"Zefra\" card in your Pendulum Zone, except \"Shaddoll Zefracore\"; Special Summon it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "zefra", "shaddoll zefracore" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
