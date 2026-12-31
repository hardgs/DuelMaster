-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71233859, "Photon Booster", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Level 4 or lower LIGHT monster on the field, except a Token; the ATK of all monsters currently on the field with its name become 2000, until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { attribute = "LIGHT", kind = "monster", levelMax = 4, isToken = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
