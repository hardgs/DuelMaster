-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68786330, "Attack Pheromones", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "attack_declared",
    description = "If a monster you control attacks a Defense Position monster, change that monster to face-up Attack Position at the end of the Damage Step if your attacking monster is Reptile-Type.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
