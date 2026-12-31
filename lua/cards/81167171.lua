-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81167171, "Hero Spirit", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the Battle Phase, if an \"Elemental HERO\" monster you controlled was destroyed by battle this turn: Make the Battle Damage from 1 of your opponent's monsters 0.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
