-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34103656, "Lemuria, the Forgotten City", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "This card's name is treated as \"Umi\". All WATER monsters gain 200 ATK and DEF.",
    stat = { atk = 200, def = 200 },
    appliesTo = function(g, t) return kit.matches({ names = { "umi" }, attribute = "WATER", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can have all WATER monsters you currently control gain Levels equal to the number of WATER monsters you currently control, until the End Phase.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
