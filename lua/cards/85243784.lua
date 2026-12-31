-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85243784, "Linkross", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can activate this effect; Special Summon a number of \"Link Tokens\" (Cyberse/LIGHT/Level 1/ATK 0/DEF 0) up to the Link Rating of the monster used for this card's Link Summon, also you cannot use \"Link Tokens\" as Link Material for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "link tokens" }, race = "Cyberse", attribute = "LIGHT", kind = "monster", level = 1, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
