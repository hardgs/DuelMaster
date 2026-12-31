-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45286019, "Geargiano Mk-III", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Special Summoned by the effect of a \"Geargia\" card: You can Special Summon 1 \"Geargia\" monster from your hand or Graveyard in Defense Position, except \"Geargiano Mk-III\", but its effects are negated.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "geargia" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
