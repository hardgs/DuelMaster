-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49633574, "Fabled Oltro", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 card from your hand to the GY; Special Summon 1 Level 3 \"Fabled\" monster from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "fabled" }, kind = "monster", level = 3 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
