-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42291297, "Flower Cardian Lightshower", function(c)
  c:ignition{
    range = { "monster" },
    description = "Your opponent cannot target \"Flower Cardian\" monsters you control with card effects, also those monsters cannot be destroyed by card effects.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { names = { "flower cardian" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "During your opponent's Draw Phase, if they draw a card(s) for their normal draw: Inflict 1500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1500, who = "opponent" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your opponent's End Phase: Activate 1 of these effects; \u{25cf} Skip the Draw Phase of your next turn.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
