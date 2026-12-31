-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71181155, "Phantom Beast Cross-Wing", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card is in the Graveyard, \"Gazelle the King of Mythical Beasts\" and all \"Phantom Beast\" monsters on the field gain 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return kit.matches({ names = { "gazelle the king of mythical beasts", "phantom beast" }, race = "Beast", kind = "monster" }, t, g) end,
  }
end)
