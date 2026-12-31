-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88616795, "Spellbook of Wisdom", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 Spellcaster monster on the field, then activate 1 of these effects; \u{25cf} That face-up monster is unaffected by other Spell effects this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Spellcaster", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
