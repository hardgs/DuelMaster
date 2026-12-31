-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13944422, "Granadora", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this monster is Normal Summoned, Flip Summoned or Special Summoned, increase your Life Points by 1000 points.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed and sent to the Graveyard, you take 2000 points of damage.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 2000, who = "me" })
    end,
  }
end)
