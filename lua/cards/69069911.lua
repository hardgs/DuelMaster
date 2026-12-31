-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69069911, "Kachi Kochi Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when this card destroys an opponent's monster by battle and sends it to the Graveyard: You can detach 1 Xyz Material from this card; it can can make a second attack in a row.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
