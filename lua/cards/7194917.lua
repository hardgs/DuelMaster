-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7194917, "Number 52: Diamond Crab King", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn: You can detach 1 Xyz Material from this card; change this card's DEF to 0, and if you do, change its ATK to 3000. These changes last until the end of this turn. If this card attacks, it is changed to Defense Position at the end of the Battle Phase. If this card is attacked, change it ",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
