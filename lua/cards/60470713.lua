-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60470713, "Madolche Ticket", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When a \"Madolche\" card(s) is returned from your side of the field or Graveyard to your hand or Main Deck by a card effect: Add 1 \"Madolche\" monster from your Deck to your hand. If you control a face-up Fairy-Type \"Madolche\" monster, you can Special Summon the monster from your Deck in face-up Attack",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "madolche" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
