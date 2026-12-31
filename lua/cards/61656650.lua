-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61656650, "Remote Revenge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a monster you control is targeted by a Spell, Trap, or Effect Monster's effect that destroys 1 monster on the field. Switch the target to an appropriate monster your opponent controls.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
