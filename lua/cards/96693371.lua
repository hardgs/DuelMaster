-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96693371, "Vision HERO Multiply Guy", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if this card is treated as a Continuous Trap: You can Tribute 1 \"HERO\" monster; Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "hero" }, kind = "monster" } }) == false then return false end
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
    description = "If this card is Special Summoned from the Spell & Trap Zone: You can make 1 face-up monster on the field gain 800 ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
