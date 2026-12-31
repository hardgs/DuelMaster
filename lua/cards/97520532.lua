-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97520532, "Gimmick Puppet Chimera Doll", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if you control this Link Summoned card: You can activate this effect; you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Machine Xyz Monsters, also take 1 \"Gimmick Puppet\" monster from your Deck, and either add it to your hand or send it ",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "gimmick puppet" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
