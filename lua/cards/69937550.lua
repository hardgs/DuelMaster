-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69937550, "Crystal Beast Amber Mammoth", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "When another face-up \"Crystal Beast\" monster you control is targeted for an attack: You can make this card the attack target instead. If this face-up card is destroyed while it is in a Monster Card Zone, you can place it face-up in your Spell & Trap Card Zone as a Continuous Spell Card, instead of s",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
