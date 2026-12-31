-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43813459, "Photon Current", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When a face-up LIGHT Dragon-Type monster you control is targeted for an attack: The attack target gains ATK equal to the attacking monster's ATK, until the end of the Damage Step.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
