-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67723438, "Emergency Teleport", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon 1 Level 3 or lower Psychic-Type monster from your hand or Deck, but banish it during the End Phase of this turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Psychic", kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
