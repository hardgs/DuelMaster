-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6602300, "Blaze Fenix, the Burning Bombardment Bird", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can inflict 300 damage to your opponent for each card on the field.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
