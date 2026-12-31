-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96561011, "Red-Eyes Darkness Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each Dragon-Type monster in your Graveyard.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { race = "Dragon", kind = "monster" } }, g) end },
  }
end)
