-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56832966, "Number S39: Utopia the Lightning", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    description = "If this card battles, your opponent cannot activate cards or effects until the end of the Damage Step.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per Chain, during damage calculation, if this card battles an opponent's monster while this card has a \"Utopia\" Xyz Monster as material (Quick Effect): You can detach 2 materials from this card; this card's ATK becomes 5000 during that damage calculation only.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 5000 })
    end,
  }
end)
