-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35306215, "Condemned Darklord", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute Summon Fairy monsters that require 2 Tributes by banishing 2 monsters from your GY instead of Tributing (it is still treated as a Tribute Summon).",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "grave", filter = { race = "Fairy", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 card; take 1 \"Darklord\" monster from your Deck, and either add it to your hand or send it to the GY.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: Gain 500 LP for each Fairy monster on the field.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
