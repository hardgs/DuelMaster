-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17732278, "Neo-Spacian Glow Moss", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks or is attacked: Your opponent draws 1 card and shows it, then, based on its type apply this effect.\n\u{25cf} Monster: End the Battle Phase of this turn.\n\u{25cf} Spell: If this card is attacking, you can change it to a direct attack instead.\n\u{25cf} Trap: Change this card to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
      kit.op(g, { op = "changePos", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
