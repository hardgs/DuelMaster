-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45379225, "Psychic Lifetrancer", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can remove from play 1 Psychic-Type monster from your Graveyard to gain 1200 Life Points.",
    operation = function(g)
      kit.op(g, { op = "heal", n = 1200, who = "me" })
    end,
  }
end)
