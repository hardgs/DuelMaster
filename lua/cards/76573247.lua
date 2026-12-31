-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76573247, "Alien Infiltrator", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, this card can move to an adjacent (horizontal) unoccupied Monster Card Zone. If no Spell, Trap or Monster Card on your opponent's side of the field is in the same column as this card, it can attack your opponent directly.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "direct_attack", dur = "end_turn" })
    end,
  }
end)
