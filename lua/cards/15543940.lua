-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15543940, "Tyrant Dino Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Fusion Summon 1 \"Dinowrestler\" monster from your Extra Deck, using monsters you control as Fusion Material. If you do, the first time that face-up monster on the field would be destroyed by battle or card effect, it is not destroyed.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
