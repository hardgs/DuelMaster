-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81954378, "Reaper Scythe - Dreadscythe", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Reaper Scythe - Dreadscythe",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { names = { "guardian dreadscythe" } } })
    end,
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to \"Guardian Dreadscythe\". It gains 500 ATK for each monster in the Graveyards.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "both", where = "grave", filter = { kind = "monster" } }, g) end },
  }
end)
