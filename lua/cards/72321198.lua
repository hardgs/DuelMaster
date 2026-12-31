-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72321198, "Arcana Force XII - The Hangman", function(c)
  c:quick{
    range = { "hand" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a card or effect is activated (Quick Effect): You can reveal this card in your hand; Special Summon 1 \"Arcana Force\" monster from your hand in Defense Position.",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "arcana force" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Summoned: Toss a coin.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Heads: Destroy 1 monster you control, and if you do, take damage equal to its or", "Tails: Destroy 1 monster your opponent controls, and if you do, inflict damage t" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
      end
    end,
  }
end)
