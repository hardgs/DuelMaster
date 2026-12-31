-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57274196, "Enlightenment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You cannot Summon the turn you activate this card. Activate at the end of the Damage Step, if a Spellcaster-Type monster you control attacked and destroyed an opponent's monster by battle. That monster can attack again (immediately).",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
