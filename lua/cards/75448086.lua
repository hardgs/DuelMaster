-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75448086, "Generaider Boss Quest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Reveal 1 \"Generaider\" monster in your hand, and if you do, add up to 2 \"Generaider\" Spells/Traps with different names from each other from your Deck to your hand, except \"Generaider Boss Quest\". Then place the revealed card on the bottom of your Deck.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "generaider" }, kind = "spelltrap" }, n = { min = 1, max = 2 } }, reveal = true })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
