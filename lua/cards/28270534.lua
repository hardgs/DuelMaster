-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28270534, "FA.I.ghting Spirit", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Target 1 \"@Ignister\" monster in your GY; Special Summon it. If an \"@Ignister\" monster(s) you control with 2300 or more ATK would be destroyed by card effect, you can banish this card from your GY instead.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "@ignister" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    description = "If this card is banished: You can activate this effect; your \"@Ignister\" monsters with 2300 or more ATK cannot be destroyed by battle this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "@ignister" }, kind = "monster", atkMin = 2300 }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "@ignister" }, kind = "monster", atkMin = 2300 }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
