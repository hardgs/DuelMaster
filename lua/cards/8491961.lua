-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8491961, "Lyrilusc - Recital Starling", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    description = "If this card is Xyz Summoned: You can target 1 face-up monster on the field; it gains 300 ATK/DEF for each material attached to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card; add 1 Level 1 Winged Beast monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Winged Beast", kind = "monster", level = 1 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
