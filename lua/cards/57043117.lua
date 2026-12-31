-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57043117, "Giant Soldier of Steel", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by other monsters' effects.",
    props = { "indestructible_effect" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 Xyz Material from this card; it gains 1000 DEF until the end of this turn, and if it does, you take no effect damage from your opponent's card effects this turn.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 1000 })
    end,
  }
end)
