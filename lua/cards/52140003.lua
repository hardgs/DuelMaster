-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52140003, "Explosive Urchin", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase: Inflict 1000 damage to your opponent. Your opponent must control a face-up Trap Card for you to activate and resolve this effect. During your 3rd End Phase after activation, send this card to the Graveyard.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
