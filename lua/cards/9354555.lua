-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9354555, "Photon Veil", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Shuffle 3 LIGHT monsters from your hand into the Deck, then add 1 to 3 Level 4 or lower LIGHT monsters from your Deck to your hand. If you add 2 or more monsters, they must have the same name.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "LIGHT", kind = "monster" }, n = { min = 3, max = 3 } }, pos = "shuffle" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "LIGHT", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
