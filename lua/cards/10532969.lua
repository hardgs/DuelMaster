-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10532969, "Hyper-Ancient Shark Megalodon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts battle damage to your opponent: You can target 1 monster your opponent controls; destroy that target.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
