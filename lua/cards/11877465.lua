-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11877465, "Evigishki Mind Augus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    mandatory = true,
    description = "When this card is Ritual Summoned: Target up to 5 cards in any Graveyard(s); shuffle those targets into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 5 }, where = "grave", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
