-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88733579, "Drill Bug", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts Battle Damage to your opponent's Life Points, you can select 1 \"Parasite Paracide\" card from your Deck, shuffle the Deck, and place \"Parasite Paracide\" on top of the Deck.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { names = { "parasite paracide" } }, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
