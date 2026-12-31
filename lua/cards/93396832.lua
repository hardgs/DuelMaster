-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93396832, "Smashing Horn", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a monster effect or Trap Card is activated that negates the Normal or Special Summon of a monster(s): Negate the activation and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
