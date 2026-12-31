-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59560625, "Shift", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent targets exactly 1 monster you control (and no other cards) for an attack, or with a Spell/Trap effect: Target another monster you control that would be an appropriate target; that attack/Spell/Trap now targets the new target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
