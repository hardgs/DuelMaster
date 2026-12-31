-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9839115, "Vagnawa the Moon-Eating Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can activate this effect; this card gains 300 ATK for each Level that the non-Tuners used had, then inflict 300 damage to your opponent for each Level that the Tuner used had.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
