-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(425934, "Goblin of Greed", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "As long as this card remains face-up on your side of the field, neither player can activate an effect by discarding from his/her hand.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
