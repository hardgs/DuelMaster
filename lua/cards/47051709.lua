-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47051709, "Photon Delta Wing", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "If this card is Normal Summoned: You can Special Summon 1 \"Photon Delta Wing\" from your hand or Deck in Defense Position, also you cannot Special Summon for the rest of this turn, except LIGHT monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "photon delta wing" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
