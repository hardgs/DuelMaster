-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10209545, "Decayed Commander", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 \"Zombie Tiger\" from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "zombie tiger" }, race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "If this card inflicts battle damage to your opponent by a direct attack: Discard 1 random card from their hand.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
