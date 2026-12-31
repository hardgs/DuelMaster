-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51782995, "Defender of Nephthys", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can destroy 1 card in your hand, and if you do, Special Summon 1 Level 4 or lower \"Nephthys\" monster from your hand, except \"Defender of Nephthys\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "nephthys" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your next Standby Phase after this card was destroyed by card effect and sent to the GY: You can destroy 1 \"Nephthys\" monster in your Deck, except \"Defender of Nephthys\".",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "nephthys" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
