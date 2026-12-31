-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4848423, "Muscle Medic", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If a player would take damage from a battle involving this card, they gain that much LP, instead.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
