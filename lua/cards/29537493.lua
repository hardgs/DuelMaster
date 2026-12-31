-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29537493, "Ursarctic Mikpolar", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can Tribute 1 other Level 7 or higher monster from your hand; Special Summon this card from your hand, also you cannot Special Summon for the rest of this turn, except monsters with a Level.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", levelMin = 7 } }) == false then return false end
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
    description = "If this card is Special Summoned: You can add 1 \"Ursarctic\" monster from your Deck to your hand, except \"Ursarctic Mikpolar\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ursarctic" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
