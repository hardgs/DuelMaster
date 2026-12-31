-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79339613, "Soul Energy MAX!!!", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control \"Obelisk the Tormentor\" whose original Attribute is DIVINE in your Monster Zone: Tribute 2 other face-up monsters; destroy as many monsters your opponent controls as possible, and if you do, inflict 4000 damage to your opponent. During the Main or Battle Phase: You can banish this car",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 2, filter = { kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 4000, who = "opponent" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "obelisk the tormentor" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
