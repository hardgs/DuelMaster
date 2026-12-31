-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28643791, "March Towards Ragnarok", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 \"Aesir\" monster you control; until the end of this turn, its effects are negated, also that face-up monster is unaffected by the effects of other Spells/Traps.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "aesir" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
