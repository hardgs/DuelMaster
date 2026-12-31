-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75081613, "Aztekipede, the Worm Warrior", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "If this card inflicts battle damage to your opponent: Send the top card of their Deck to the Graveyard.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
