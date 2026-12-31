-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86066372, "Accesscode Talker", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    description = "If this card is Link Summoned: You can target 1 Link Monster that was used as material for its Link Summon; this card gains ATK equal to that monster's Link Rating x 1000.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can banish 1 Link Monster from your field or GY; destroy 1 card your opponent controls, also for the rest of this turn, you cannot banish monsters with that same Attribute to activate this effect of \"Accesscode Talker\".",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "accesscode talker" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
