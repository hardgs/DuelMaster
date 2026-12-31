-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14430063, "Archfiend Interceptor", function(c)
  c:ignition{
    range = { "monster" },
    description = "While you control this face-up Attack Position card, when an opponent's monster declares an attack, inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
