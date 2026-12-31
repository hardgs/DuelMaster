-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68392533, "Telekinetic Charging Cell", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a Psychic-Type monster. You do not have to pay Life Points to activate its effect(s).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Psychic", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
