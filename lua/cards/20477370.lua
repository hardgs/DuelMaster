-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20477370, "Rikka Sacred Queen Strenna", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 2 materials from this card; Special Summon 1 Plant Xyz Monster from your Extra Deck in Defense Position, except \"Rikka Sacred Queen Strenna\", then if you Special Summoned a \"Rikka\" Xyz Monster, you can attach 1 \"Rikka\" monster from your Deck to it.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { race = "Plant", kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) is Tributed (except during the Damage Step): You can Set 1 \"Rikka\" Trap from your Deck or GY.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "rikka" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
