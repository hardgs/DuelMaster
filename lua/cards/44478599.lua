-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44478599, "Sunavalon Melias", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    description = "If this card is Link Summoned: You can Special Summon 1 \"Sunseed Genius Loci\" from your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "sunseed genius loci" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card cannot be targeted for attacks, but does not prevent your opponent from attacking you directly.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 \"Sunvine\" Link Monster you control that this card points to; this turn, it can attack a number of times each Battle Phase, up to the number of \"Sunavalon\" Link Monsters you currently control.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "sunvine" }, kind = "monster", isLink = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
