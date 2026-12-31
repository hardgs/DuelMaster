-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96051150, "Hazy Flame Mantikor", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card with card effects.",
    props = { "cannot_be_targeted" },
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 FIRE monster, except this card, from your hand or face-up from your side of the field to the Graveyard; this card cannot be destroyed by card effects this turn.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
