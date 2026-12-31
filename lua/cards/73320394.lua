-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73320394, "Evil Lord - Zorc", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 2 cards, including this card; add 1 Level 8 Fiend monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 2, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fiend", kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your Fiend monster is destroyed by battle: You can Special Summon this card from your GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can roll a six-sided die and apply this effect based on the result.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1, 2, 3, or 4: Take control of, or destroy, 1 monster your opponent controls.", "5 or 6: Destroy 1 card you control." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
