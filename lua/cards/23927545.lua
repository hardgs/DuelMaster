-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23927545, "Jurrac Protops", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each monster your opponent controls.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" } }, g) end },
  }
end)
