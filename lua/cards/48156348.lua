-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48156348, "Gladiator Beast Gyzarus", function(c)
  c:ignition{
    range = { "monster" },
    description = "(You do not use \"Polymerization\".) When this card is Special Summoned: You can target up to 2 cards on the field; destroy those targets.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase, if this card battled: You can return it to the Extra Deck; Special Summon 2 \"Gladiator Beast\" monsters from your Deck, except \"Gladiator Beast Bestiari\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
