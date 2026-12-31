-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7572887, "D.D. Warrior Lady", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "After damage calculation, when this card battles an opponent's monster: You can banish that monster, also banish this card.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
