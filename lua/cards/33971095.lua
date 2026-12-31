-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33971095, "Vendread Nightmare", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 or more \"Vendread\" monsters from your hand and/or field, then target 1 face-up monster you control; increase its Level by the number of monsters Tributed, until the end of this turn. When your attacking \"Vendread\" Ritual Monster destroys an opponent's monster by batt",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "vendread" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
