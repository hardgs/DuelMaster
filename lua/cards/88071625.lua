-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88071625, "The Tyrant Neptune", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card by Tributing 1 monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    mandatory = true,
    description = "When this card is Tribute Summoned: Target 1 Effect Monster in the Graveyard that was Tributed for the Tribute Summon; this card's name becomes that target's name, and this card gains that target's effects.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
