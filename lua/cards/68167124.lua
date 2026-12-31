-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68167124, "Stinging Swordsman", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "When this card inflicts Battle Damage to your opponent: Return all face-up cards in your opponent's Spell & Trap Card Zones to the hand.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
