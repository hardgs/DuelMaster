-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2434862, "Cubic Ascension", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When an opponent's monster declares an attack: Special Summon 1 \"Vijam the Cubic Seed\" from your Deck, and if you do, change the attack target to it, and perform damage calculation. If your opponent's LP are at least 2000 higher than yours: You can banish this card from your GY; Special Summon 1 \"Vi",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "vijam the cubic seed" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vijam the cubic seed" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
