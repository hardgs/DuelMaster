-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78859567, "Packet Link", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During Main Phase 2: Special Summon any number of Level 2 or lower monsters with different names from your hand, Deck, and/or GY to your zone(s) a Link Monster(s) points to.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", levelMax = 2 }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
