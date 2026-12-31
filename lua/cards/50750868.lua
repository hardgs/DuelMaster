-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50750868, "T.G. Trident Launcher", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned, you can: Special Summon 3 \"T.G.\" monsters (1 from your hand, 1 from your Deck, and 1 from your GY) in Defense Position to your zones this card points to, also you cannot Special Summon monsters for the rest of this turn, except \"T.G.\" monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
