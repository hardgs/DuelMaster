-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3825890, "Gravekeeper's Visionary", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card by Tributing 1 \"Gravekeeper's\" monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "gravekeeper's" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each \"Gravekeeper's\" monster in your Graveyard.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "gravekeeper's" }, kind = "monster" } }, g) end },
  }
end)
