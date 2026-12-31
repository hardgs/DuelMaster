-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24317029, "Gravekeeper's Spy", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Special Summon 1 \"Gravekeeper's\" monster with 1500 or less ATK from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gravekeeper's" }, kind = "monster", atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
