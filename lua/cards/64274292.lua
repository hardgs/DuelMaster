-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64274292, "Meteorain", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During this turn, when your monsters attack with an ATK that is higher than the DEF of your opponent's Defense Position monster, inflict the difference as Battle Damage to your opponent's Life Points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
