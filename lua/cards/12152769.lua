-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12152769, "Scrounging Goblin", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "If this card inflicts battle damage to your opponent: They can hand you 1 card from their hand to negate this effect, otherwise you add 1 \"Goblin\" card from your Deck to your hand, except \"Goblin Fan\".",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "goblin" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
