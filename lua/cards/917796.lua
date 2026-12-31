-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(917796, "Gagagatag", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Gagagatag",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Gagaga\" monsters you currently control gain 500 ATK for each \"Gagaga\" monster you currently control, until your next Standby Phase.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return kit.matches({ names = { "gagaga" }, kind = "monster" }, t, g) end,
  }
end)
