-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18210764, "Pendulumucho", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if this card was activated this turn: You can target 1 of your Pendulum Monsters, that is banished or in your GY, except \"Pendulumucho\"; add it to your Extra Deck face-up.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "pendulumucho" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can Special Summon 1 face-up Level 1 Pendulum Monster from your Extra Deck, except \"Pendulumucho\", but banish it when it leaves the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", level = 1, faceUp = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
