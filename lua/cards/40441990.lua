-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40441990, "World Legacy - \"World Key\"", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 \"World Legacy\" card; you can Tribute Summon 1 monster during your Main Phase this turn, in addition to your Normal Summon/Set.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "world legacy" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
