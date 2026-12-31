-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3027001, "Fake Trap", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when your opponent activates a Spell, Trap, or Effect Monster's effect that would destroy a Trap Card(s) you control. Destroy this card instead. (If the cards that would have been destroyed are face-down, you can look at them to confirm.)",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
