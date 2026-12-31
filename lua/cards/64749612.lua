-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64749612, "Yellow Ninja", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal Summoned or flipped face-up: You can Special Summon 1 Level 4 or lower \"Ninja\" monster from your hand in Attack Position or face-down Defense Position, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except \"Ninja\" monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "ninja" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
