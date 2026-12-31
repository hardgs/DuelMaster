-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10065487, "Branded Loss", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 monster your opponent controls that was Special Summoned from the Extra Deck and 1 Fusion Monster you control; shuffle them into the Deck(s), also, during the End Phase of this turn, each player can Special Summon 1 Fusion Monster that mentions \"Fallen of Albaz\" as material from their own E",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "extra", "deck" }, who = "opponent", filter = { kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "fallen of albaz" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
