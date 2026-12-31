-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26285788, "Trial and Tribulation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only activate 1 \"Trial and Tribulation\" per turn. During the End Phase of the turn this card was activated, apply this effect, depending on the number of monsters you Tributed from the field and from your hand this turn, except Tokens.\n\u{25cf} 1: Draw 1 card.\n\u{25cf} 2: Add 2 monsters from your Graveyar",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 2, max = 2 } }, reveal = true })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { faceUp = true }, n = { min = 1, max = 3 } } })
    end,
  }
end)
