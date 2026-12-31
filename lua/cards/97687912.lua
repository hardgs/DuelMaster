-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97687912, "Fairy Meteor Crush", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "attack_declared",
    description = "If the equipped monster attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
