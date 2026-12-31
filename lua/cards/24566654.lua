-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24566654, "Crimson Fire", function(c)
  c:trigger{
    range = { "set" },
    speed = 3,
    event = "activated",
    description = "When your opponent activates a Spell/Trap Card that would inflict damage to you, while you control a \"Red Dragon Archfiend\": Your opponent takes twice the effect damage you would have taken, instead.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
