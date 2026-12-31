-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99000151, "Necro Fleur", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed by a card effect and sent to the Graveyard, you can Special Summon 1 \"Sorciere de Fleur\" from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "sorciere de fleur" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
