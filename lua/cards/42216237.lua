-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42216237, "Angel of Zera", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each of your opponent's banished cards.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "opponent", where = "banished", filter = {} }, g) end },
  }
end)
