-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80368942, "Cocoon Party", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon 1 \"Chrysalis\" monster from your Deck for each \"Neo-Spacian\" monster with a different name in your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "chrysalis" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
