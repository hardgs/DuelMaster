-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49407319, "Star Mine", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card in its owner's possession is destroyed by an opponent's attack or card effect: Take 2000 damage, then inflict 2000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 2000, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If a monster in this card's adjacent zone is destroyed by your opponent's attack or card effect: Destroy this card, and if you do, take 2000 damage, then inflict 2000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 2000, who = "opponent" })
    end,
  }
end)
