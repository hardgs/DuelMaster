-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84389640, "Attack of the Cornered Rat", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "phase_start",
    description = "If a Level 3 or lower Normal Monster you control battles, during the Damage Step you can pay Life Points in multiples of 100. The ATK of the opponent's monster is reduced by the amount of Life Points you paid, until the End Phase. (You cannot pay more Life Points than the ATK of the opponent's monst",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
