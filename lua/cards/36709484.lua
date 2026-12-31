-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36709484, "Theorealize Past Lull", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If you control an \"Artmage\", \"DoomZ\", or \"Elfnote\" card: You can Special Summon 1 \"Medius the Pure\" from your hand or Deck. Your opponent cannot activate cards or effects when that monster is Special Summoned.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "artmage" }, kind = "monster" } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "medius the pure" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY, then target 1 Fusion, Synchro, or Xyz Monster in your GY; Special Summon it to your zone a Link Monster points to.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", isFusion = true, isSynchro = true, isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
