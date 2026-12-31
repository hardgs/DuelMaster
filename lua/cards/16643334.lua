-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16643334, "Starliege Photon Blast Dragon", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "xyz_summoned",
    description = "If this card is Xyz Summoned: You can Special Summon 1 \"Photon\" monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "photon" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "grave", "banished" },
    speed = 2,
    description = "Once per opponent's turn (Quick Effect): You can detach 1 material from this card, then target 1 of your \"Galaxy-Eyes Photon Dragon\" that is banished or in your GY; Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "galaxy-eyes photon dragon" }, race = "Dragon" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
