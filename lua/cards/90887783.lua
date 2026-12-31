-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90887783, "Draconnection", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Reveal 1 Dragon-Type monster in your hand, add 1 Dragon-Type monster with the same Level from your Deck to your hand, then shuffle the revealed monster into the Deck.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
