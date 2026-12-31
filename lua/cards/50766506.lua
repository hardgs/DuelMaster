-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50766506, "Ninjitsu Art of Duplication", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 \"Ninja\" monster; Special Summon any number of \"Ninja\" monsters from your Deck, in face-up Attack Position or face-down Defense Position, with combined Levels less than or equal to the Level of the Tributed monster.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "ninja" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ninja" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 2,
    event = "left_field",
    mandatory = true,
    description = "When this card leaves the field: Destroy those monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
