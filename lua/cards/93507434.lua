-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93507434, "Dinowrestler Capaptera", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls more monsters than you do: You can target 1 monster your opponent controls; send it to the GY.",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as Link Material for the Link Summon of a \"Dinowrestler\" monster: You can activate this effect; the Link Monster that used this card as material gains 1000 ATK until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
