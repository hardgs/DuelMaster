-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90814668, "Tyrant Farm", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 Effect Monster; Special Summon 1 non-Effect Monster with the same original Type/Attribute from your GY.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", isEffect = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
