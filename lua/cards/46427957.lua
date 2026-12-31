-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46427957, "Ruin, Queen of Oblivion", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this attacking card destroys an opponent's monster by battle: You can activate this effect; this card can make a second attack in a row.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
