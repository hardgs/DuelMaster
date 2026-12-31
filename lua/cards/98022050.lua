-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98022050, "Animadorned Archosaur", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can destroy 1 Dinosaur monster in your hand or face-up field, except \"Animadorned Archosaur\", then add 1 Reptile, Sea Serpent, or Winged Beast monster with the same original Level as that destroyed monster, OR 1 \"Evolution Pill\" Spell, from your Deck t",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Dinosaur", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "evolution pill" }, race = "Winged Beast", kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
