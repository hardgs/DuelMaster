-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1127737, "Sargasso the D.D. Battlefield", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a monster is Xyz Summoned: The Summoning player takes 500 damage. During each player's End Phase, the turn player takes 500 damage if they control a face-up Xyz Monster.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
