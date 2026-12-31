-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(703897, "Orcust Crescendo", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When a Spell/Trap Card, or monster effect, is activated while you control an \"Orcust\" Link Monster: Negate the activation, and if you do, banish that card.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY; add to your hand 1 of your DARK Machine monsters that is banished or in your Deck. You cannot Special Summon monsters the turn you activate this effect, except DARK Machine monsters.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
