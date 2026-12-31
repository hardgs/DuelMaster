-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92729410, "Baby Raccoon Ponpoko", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 Level 2 Beast-Type monster from your Deck in face-down Defense Position, except \"Baby Raccoon Ponpoko\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "baby raccoon ponpoko" }, race = "Beast", kind = "monster", level = 2, faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
