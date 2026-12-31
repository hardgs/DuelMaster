-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43644025, "Cocoon Rebirth", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can Tribute 1 face-up \"Chrysalis\" monster you control to Special Summon 1 \"Neo-Spacian\" monster written in the card text of that card from either player's Graveyard.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "grave", filter = { names = { "chrysalis", "neo-spacian" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
