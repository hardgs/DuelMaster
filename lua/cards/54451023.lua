-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54451023, "Plant Food Chain", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 Plant-Type monster you control; equip this card to that target. It gains 500 ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Plant", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "destroyed",
    description = "If this card is destroyed by a card effect while equipped: You can target 1 Plant-Type monster in your Graveyard; Special Summon that target.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Plant", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
