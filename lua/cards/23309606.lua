-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23309606, "Infernal Incinerator", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each monster your opponent controls.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" } }, g) end },
  }
end)
