-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80230510, "Tribute Burial", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You cannot Special Summon for the rest of this turn. Once during this turn, you can conduct a Tribute Summon that requires 2 Tributes by banishing 1 monster from each Graveyard instead of Tributing (it is still treated as a Tribute Summon).",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
