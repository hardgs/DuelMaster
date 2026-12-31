-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88205593, "Wattcobra", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack your opponent directly.",
    props = { "direct_attack" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "When this card inflicts Battle Damage to your opponent by a direct attack: Add 1 \"Watt\" monster from your Deck to your hand.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "watt" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
