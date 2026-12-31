-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11248645, "Highness Archfiend", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal Summoned: You can banish 1 \"Archfiend\" card from your GY; add 2 \"Archfiend\" cards from your Deck to your hand, except \"Highness Archfiend\", also you cannot Special Summon from the Extra Deck for the rest of this turn, except \"Archfiend\" monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "archfiend" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "archfiend" } }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your Ritual Monster is destroyed by battle while this card is in your GY: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
