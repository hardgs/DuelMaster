-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12652643, "Ultimate Ancient Gear Golem", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed: You can target 1 \"Ancient Gear Golem\" in your GY; Special Summon it, ignoring its Summoning conditions.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "ancient gear golem" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
