-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43834302, "Synchro Fellowship", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 2 monsters from your Deck to your hand (1 \"Junk Synchron\" and 1 monster that mentions \"Junk Warrior\" or \"Stardust Dragon\"), then discard 1 card.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 2, max = 2 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target 1 Synchro Monster you control; reduce its Level by 1, then you can Normal Summon 1 \"Synchron\" monster during your Main Phase this turn, in addition to your Normal Summon/Set (you can only gain this effect once per turn).",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
    end,
  }
end)
