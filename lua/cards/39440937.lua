-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39440937, "Intercept Wave", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "All Synchro Monsters on the field are changed to Defense Position. And then, return all face-up Synchro Monsters to the Extra Deck during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isSynchro = true, faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
