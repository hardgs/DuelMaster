-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93730230, "Chronomaly Crystal Chrononaut", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when this card is targeted for an attack: You can detach 1 Xyz Material from this card; this turn, this card cannot be destroyed by battle or by card effects, also your opponent takes any Battle Damage you would have taken from battles involving this card.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
