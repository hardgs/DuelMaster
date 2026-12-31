-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4682617, "Abyss Actors' Curtain Call", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an \"Abyss Script\" Spell Card or effect is activated this turn: Add face-up \"Abyss Actor\" Pendulum Monsters from your Extra Deck to your hand, up to the number of \"Abyss Script\" Spells in your GY. Then, you can Special Summon \"Abyss Actor\" Pendulum Monsters from your hand with different names, up ",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "abyss actor" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "abyss actor" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
