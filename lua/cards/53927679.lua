-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53927679, "Fire Trooper", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Summoned, you can send it to the Graveyard to inflict 1000 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
