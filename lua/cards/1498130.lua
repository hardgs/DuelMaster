-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1498130, "Kagemusha of the Six Samurai", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "During either player's turn, when exactly 1 face-up \"Six Samurai\" monster you control is targeted by a Spell Card, Trap Card, or card effect that could have targeted this card: You can activate this effect; that Spell/Trap/effect now targets this face-up card on the field, instead.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
