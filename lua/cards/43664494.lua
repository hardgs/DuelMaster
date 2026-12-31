-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43664494, "Prank-Kids Pranks", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 \"Prank-Kids\" card; Special Summon 1 \"Prank-Kids Token\" (Pyro/FIRE/Level 1/ATK 0/DEF 0), but it cannot be Tributed.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "prank-kids" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Prank-Kids", atk = 0, def = 0, level = 1, attribute = "FIRE" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your End Phase: You can target 3 \"Prank-Kids\" cards in your GY, except \"Prank-Kids Pranks\"; shuffle all 3 into the Deck, then draw 1 card.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "prank-kids", "prank-kids pranks" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
