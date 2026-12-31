-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80108118, "X-Saber Urbellum", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "When this card inflicts Battle Damage to your opponent while they have 4 or more cards in their hand, place 1 random card from their hand on top of their Deck.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
