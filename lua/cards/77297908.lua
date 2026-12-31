-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77297908, "Abyss Playhouse - Fantastic Theater", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 \"Abyss Actor\" Pendulum Monster and 1 \"Abyss Script\" Spell in your hand; add 1 \"Abyss Script\" Spell from your Deck to your hand, with a different name than that revealed Spell. While you control a Pendulum Summoned \"Abyss Actor\" Pendulum Monster, any monster effect activated by your ",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "abyss script" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 1 } } })
    end,
  }
end)
