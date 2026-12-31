-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39552584, "Grapha, Dragon Overlord of Dark World", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a monster effect, or a Normal Spell/Trap Card, while you have a card(s) in your hand (Quick Effect): You can activate this effect; the activated effect becomes \"Your opponent discards 1 card\".",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "discardRandom", who = "opponent", n = 1 })
    end,
  }
  c:ignition{
    range = { "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Fusion Summoned card in its owner's control leaves the field because of an opponent's card: You can Special Summon 1 of your \"Grapha, Dragon Lord of Dark World\" that is banished or in your GY, then each player with a hand discards 1 card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished" }, filter = { names = { "grapha, dragon lord of dark world" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
