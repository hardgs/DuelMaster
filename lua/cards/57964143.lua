-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57964143, "Arbitration of White", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Fish monster you control; it is treated as a Tuner this turn. When an opponent's monster declares an attack: You can discard 1 Fish monster; change all monsters your opponent controls to Defense Position. If your Fish monster is destroyed by battle or sent to your GY: You can send t",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { race = "Fish", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "spelltrap", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Fish", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
