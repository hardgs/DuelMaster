-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(101403030, "The Winged Dragon of Ra, Sun God of Darkness", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other cards' effects.",
    props = { "indestructible_effect" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Main Phase (Quick Effect): You can discard any number of \"Sun God\" cards, then choose that number of your opponent's used Main Monster Zones; your opponent must send monsters in those zones to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "sun god" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
