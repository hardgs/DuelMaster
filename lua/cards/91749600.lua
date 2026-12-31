-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91749600, "Vala, Seidhr of the Generaider Bosses", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card is in your hand or GY: You can send 1 other \"Generaider\" card from your hand to the GY; Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "generaider" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can Special Summon 1 \"Generaider\" monster from your hand or GY, except \"Vala, Seidhr of the Generaider Bosses\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "generaider" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
