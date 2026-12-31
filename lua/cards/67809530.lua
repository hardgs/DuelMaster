-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67809530, "The Crimson King", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can add 1 card that mentions \"Red Dragon Archfiend\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "red dragon archfiend" }, race = "Dragon" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a monster effect (Quick Effect): You can banish this card you control; Special Summon 1 \"Red Dragon Archfiend\" from your Extra Deck (this is treated as a Synchro Summon), and if you do, its ATK becomes doubled, also it cannot be destroyed by your opponent's card effects.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "red dragon archfiend" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "scaleStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "permanent" })
    end,
  }
end)
