-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42015635, "Neo Space", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Neo Space",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "\"Elemental HERO Neos\" and all Fusion Monsters that specifically list \"Elemental HERO Neos\" as a Fusion Material gain 500 ATK. Fusion Monsters that specifically list \"Elemental HERO Neos\" as a Fusion Material do not have to activate their effects during the End Phase that shuffle them into the Extra ",
    stat = { atk = 500 },
    appliesTo = function(g, t) return kit.matches({ names = { "elemental hero neos" }, kind = "monster", isFusion = true }, t, g) end,
  }
end)
