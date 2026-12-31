-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70074904, "D.D. Assailant", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "After damage calculation, when this card is destroyed by battle with an opponent's monster: Banish that monster, also banish this card.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
