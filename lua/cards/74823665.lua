-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74823665, "Inferno", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle and sends it to the GY: Inflict 1500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1500, who = "opponent" })
    end,
  }
end)
