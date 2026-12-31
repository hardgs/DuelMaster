-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53701457, "Number 28: Titanic Moth", function(c)
  c:continuous{
    range = { "monster" },
    description = "If you control no other monsters, this card can attack directly, but when it does so using this effect, the battle damage inflicted to your opponent is halved.",
    props = { "direct_attack" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts battle damage to your opponent: You can detach 1 Xyz Material from this card; inflict 500 damage to your opponent for each card in their hand.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
