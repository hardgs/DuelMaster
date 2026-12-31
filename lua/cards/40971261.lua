-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40971261, "Dirge of the Lost Dragon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During the End Phase, if this card halved a player's LP this turn, send this card to the GY. While your opponent controls a monster, this card cannot be destroyed by card effects.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
