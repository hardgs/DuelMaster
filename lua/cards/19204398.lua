-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19204398, "Ally of Justice Light Gazer", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each LIGHT monster in your opponent's Graveyard.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "opponent", where = "grave", filter = { attribute = "LIGHT", kind = "monster" } }, g) end },
  }
end)
