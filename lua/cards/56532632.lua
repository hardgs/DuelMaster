-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56532632, "Chivalry", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only during the Battle Phase, when the effect of an opponent's Effect Monster is activated. Negate the activation and destroy that card.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
