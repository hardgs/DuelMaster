-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40418351, "Cyberdark Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each Monster Card in your Graveyard.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { kind = "monster" } }, g) end },
  }
end)
