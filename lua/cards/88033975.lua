-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88033975, "Armades, Keeper of Boundaries", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks or is attacked, your opponent cannot activate cards or effects until the end of the Damage Step.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
end)
