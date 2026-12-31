-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21521304, "Number 39: Utopia Beyond", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    mandatory = true,
    description = "If this card is Xyz Summoned: The ATK of all monsters your opponent currently controls become 0.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 Xyz Material from this card, then target 1 face-up Xyz Monster you control and 1 \"Utopia\" monster in your Graveyard; banish the first target, and if you do, Special Summon the second target, then gain 1250 LP.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "utopia" }, kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
