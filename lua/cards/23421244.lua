-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23421244, "Reborn Zombie", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "While you have no cards in your hand and this card is in Attack Position, it cannot be destroyed by battle.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
