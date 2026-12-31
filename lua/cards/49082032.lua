-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49082032, "Resurgam Xyz", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All Xyz Monsters you control gain 800 ATK.",
    stat = { atk = 800 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", isXyz = true }, t, g) end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 Spell, then target 1 Xyz Monster you control; Special Summon from your Extra Deck, 1 \"Number C\" monster or 1 \"CXyz\" monster, with the same Type as that monster you control but 1 Rank higher, by using it as material. (This is treated as an Xyz Summon. Transfer its mat",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
