-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42209438, "Legendary Lord Six Samurai - Kizan", function(c)
  c:continuous{
    range = { "monster" },
    description = "\"Six Samurai\" monsters you control gain 600 ATK/DEF during the Battle Phase only.",
    stat = { atk = 600, def = 600 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "six samurai" }, kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your opponent's Main Phase (Quick Effect): You can banish 1 \"Six Strike\" card from your GY, then target 1 card on the field; destroy it.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "six strike" } } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If you control 2 or more \"Six Samurai\" monsters: You can Special Summon this card from the GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
