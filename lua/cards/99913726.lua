-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99913726, "Predaplant Drosophyllum Hydra", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Special Summon this card (from your hand or GY) by Tributing 1 monster on either player's field with a Predator Counter.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is on the field or in your GY (Quick Effect): You can banish 1 other \"Predaplant\" monster from your GY, then target 1 face-up monster on the field; it loses 500 ATK.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "predaplant" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
    end,
  }
end)
