-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48814566, "Banquet of Millions", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish any number of cards from your Extra Deck face-down, and banish the same number of random face-down cards from your opponent's Extra Deck, face-up, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { faceUp = false }, n = { min = 1, max = 99, all = true } }, faceDown = true })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = { "extra", "deck" }, filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
end)
