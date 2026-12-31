-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61032879, "Synchronized Realm", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time you Synchro Summon a Synchro Monster, inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
