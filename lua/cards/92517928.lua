-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92517928, "Galaxy-Eyes Antimatter Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 material from this card; it can make up to 2 attacks on monsters during each Battle Phase this turn, then if the detached material was a monster, you can send 1 monster with the same Type as that monster from your Deck to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
