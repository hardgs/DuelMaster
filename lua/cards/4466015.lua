-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4466015, "Venom Burn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 monster with a Venom Counter(s). Remove all Venom Counters from that card, and inflict 700 damage to your opponent for each Venom Counter removed.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 700, who = "opponent" })
    end,
  }
end)
