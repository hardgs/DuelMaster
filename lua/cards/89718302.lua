-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89718302, "Abare Ushioni", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can toss a coin and call it. If you call it right, inflict 1000 damage to your opponent. If you call it wrong, you take 1000 damage.",
    operation = function(g)
      if g:random(2) == 0 then
        kit.op(g, { op = "damage", who = "opponent", n = 1000 })
      else
        kit.op(g, { op = "damage", who = "me", n = 1000 })
      end
    end,
  }
end)
