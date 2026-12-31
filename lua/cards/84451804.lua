-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84451804, "Des Frog", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "tribute_summoned",
    description = "When this card is Tribute Summoned, you can Special Summon \"Des Frog\"(s) from your hand or Deck up to the number of \"T.A.D.P.O.L.E.\"(s) in your Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "des frog" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
