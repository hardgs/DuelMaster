-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52833089, "Black Thunder", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a \"Blackwing\" monster you control is destroyed by battle and sent to the Graveyard. Inflict 400 damage to your opponent for each card your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
    end,
  }
end)
