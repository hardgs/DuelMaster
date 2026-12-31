-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71187462, "Blackwing - Vata the Emblem of Wandering", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Blackwing\" monster other than \"Blackwing - Vata the Emblem of Wandering\", you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can send this card on the field to the GY along with 1 or more non-Tuner \"Blackwing\" monsters from your Deck, so that the total Levels sent equal exactly 8, and if you do, Special Summon 1 \"Black-Winged Dragon\" from your Extra Deck, also you cannot Special Summon monsters",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "black-winged dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
