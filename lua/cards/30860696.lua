-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30860696, "Rocket Warrior", function(c)
  c:continuous{
    range = { "monster" },
    description = "During your Battle Phase, this card cannot be destroyed by battle and you take no battle damage from attacks involving this card.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "If this card attacks a monster, after damage calculation: That attack target loses 500 ATK until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
    end,
  }
end)
