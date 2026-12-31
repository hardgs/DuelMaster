-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48439321, "Madolche Waltz", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a \"Madolche\" monster you control attacks or is attacked, after damage calculation: Inflict 300 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
