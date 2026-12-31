-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56995655, "Ominous Fortunetelling", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    description = "During your Standby Phase, select 1 random card from your opponent's hand. Call the type of card (Monster, Spell, or Trap). If you call it right, inflict 700 points of damage to your opponent's Life Points. You can use this effect only once per turn.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 700, who = "opponent" })
    end,
  }
end)
