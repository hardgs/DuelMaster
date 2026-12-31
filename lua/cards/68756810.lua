-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68756810, "Cutter Shark", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When 1 monster you control (and no other cards) is targeted for an attack or with a card effect, and this card is in your hand or GY (Quick Effect): You can Tribute that monster; Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can activate this effect; add 1 WATER monster from your GY to your hand during the End Phase of this turn, except \"Cutter Shark\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
