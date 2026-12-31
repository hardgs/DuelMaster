-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38992735, "Wave-Motion Cannon", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase: You can send this face-up card to the GY; inflict 1000 damage to your opponent for each of your Standby Phases that have passed since this card was activated.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
