-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18458255, "Dream Tower of Princess Nemleria", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 2 face-down cards from your Extra Deck, face-down; add 2 Level 10 Beast monsters with different names from your Deck to your hand. You cannot Special Summon monsters from the Extra Deck the turn you activate this effect, except Pendulum Monsters. If a \"Nemleria\" monster(s) you control",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Beast", kind = "monster", level = 10 }, n = { min = 2, max = 2 } }, reveal = true })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
end)
