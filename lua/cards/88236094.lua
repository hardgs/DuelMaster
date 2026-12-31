-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88236094, "Aswan Apparition", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    description = "If this card inflicts Battle Damage to your opponent's Life Points, you can return 1 Trap Card from your Graveyard to the top of your Deck.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "trap" }, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
