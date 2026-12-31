-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18809562, "Magical Contract Door", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 1 Spell Card from your hand to your opponent's hand, then add 1 Level 7 or 8 DARK monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "DARK", kind = "spell", level = 7 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
