-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23535429, "Stronghold Guardian", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If a Defense Position monster you control is attacked, you can send this card from your hand to the Graveyard during the Damage Step to have your attacked monster gain 1500 DEF until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 1500 })
    end,
  }
end)
