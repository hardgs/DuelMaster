-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28118128, "Baby Raccoon Tantan", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Special Summon 1 Level 2 Beast-Type monster from your Deck, except \"Baby Raccoon Tantan\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Beast", kind = "monster", level = 2 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
