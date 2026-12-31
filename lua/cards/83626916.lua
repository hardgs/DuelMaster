-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83626916, "D.D. Post", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Monsters you control gain 300 ATK for each card type (Monster, Spell, or Trap) among your banished cards.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "spell" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Main Phase: You can banish 1 card from your hand or GY, then you can shuffle 1 of your banished cards into the Deck.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "grave", "hand" }, filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 2,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can place it face-up on your field. Post\" once per turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
