-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30350202, "Eclipse, Dragon Ruler of Catastrophes", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Xyz Summoned: You can target 1 Level 4 or lower \"Dragon Ruler\" monster in your GY or banishment; Special Summon 1 Level/Rank 7 \"Dragon Ruler\" monster that is mentioned on that targeted monster from your Deck or banishment, then shuffle the targeted monster into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "dragon ruler" }, race = "Dragon", kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "banished" }, filter = { names = { "dragon ruler" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a Spell/Trap Card or effect (Quick Effect): You can detach 2 materials from this card; negate the activation, and if you do, banish that card.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isSpell() end,
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
