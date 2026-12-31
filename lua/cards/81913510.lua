-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81913510, "NEX", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 1 face-up \"Neo-Spacian\" monster you control to the Graveyard. Special Summon 1 Level 4 monster with the same name from your Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "neo-spacian" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
