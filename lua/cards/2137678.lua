-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2137678, "Meklord Army of Granel", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each \"Meklord\" monster on the field, except this card.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "both", where = "monster", filter = { names = { "meklord" }, kind = "monster" } }, g) end },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can target 1 face-up monster your opponent controls; halve that target's ATK, until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 0.5, dur = "end_turn" })
    end,
  }
end)
