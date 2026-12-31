-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88240808, "Kycoo the Ghost Destroyer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts battle damage to your opponent: You can target up to 2 monsters in their Graveyard; banish those targets.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "grave", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Your opponent cannot banish cards from either player's Graveyard.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
