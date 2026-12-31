-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7392745, "Chewbone", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Special Summon 3 \"Chewbone Jr.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
