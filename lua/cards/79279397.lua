-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79279397, "D-Boyz", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can Special Summon any number of \"D-Boyz\" from your Deck in face-up Attack Position, then you take 1000 damage for each monster Special Summoned by this effect.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "d-boyz" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "damage", n = 1000, who = "me" })
    end,
  }
end)
