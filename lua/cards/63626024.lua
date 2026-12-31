-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63626024, "Ninjitsu Art of Mirage-Transformation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 \"Ninja\" monster, then target 1 monster in your opponent's GY; Special Summon it to your field. It is also treated as a \"Ninja\" monster while this card is face-up on the field.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "ninja" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 2,
    event = "left_field",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card leaves the field, send that monster to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
