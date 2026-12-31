-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39613288, "Dark Supremacy", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target face-up cards your opponent controls, up to the number of \"Dark Fusion\" and Spells that mention it in your GY; negate their effects until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { names = { "dark fusion" }, isFusion = true, faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY, except the turn it was sent there: You can banish it, then target up to 5 \"HERO\" monsters in your GY and/or banishment; shuffle them into the Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 5 }, where = { "grave", "banished" }, who = "me", filter = { names = { "hero" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
