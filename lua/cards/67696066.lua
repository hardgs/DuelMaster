-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67696066, "Performage Trick Clown", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can target 1 \"Performage\" monster in your GY; Special Summon it, but its ATK/DEF become 0, then you take 1000 damage.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "performage" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "damage", n = 1000, who = "me" })
    end,
  }
end)
