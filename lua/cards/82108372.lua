-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82108372, "Mudora", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each Fairy-Type monster in your Graveyard.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { race = "Fairy", kind = "monster" } }, g) end },
  }
end)
