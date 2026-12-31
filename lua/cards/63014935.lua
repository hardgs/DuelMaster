-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63014935, "Volcanic Queen", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can send 1 other card you control to the Graveyard to inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your End Phase, either Tribute 1 other monster or take 1000 damage.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
