-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36468556, "Ceasefire", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a face-down Defense Position monster or an Effect Monster is on the field: Change all face-down Defense Position monsters on the field to face-up Defense Position (Flip monsters' effects are not activated at this time), also inflict 500 damage to your opponent for each Effect Monster on the field",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
