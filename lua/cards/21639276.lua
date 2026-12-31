-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21639276, "Kashtira Preparations", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Special Summon 1 of your \"Kashtira\" monsters that is banished or in your hand. If your opponent activates a Trap Card or effect, you control a \"Kashtira\" monster, and this card is already face-up in your Spell & Trap Zone: You can look at your opponent's hand, and if you do, banish 1 card fr",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "banished", "hand" }, filter = { names = { "kashtira" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
end)
