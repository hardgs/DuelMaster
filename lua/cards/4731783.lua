-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4731783, "A Bao A Qu, the Lightless Shadow", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can discard 1 card, then activate 1 of these effects; \u{25cf} Destroy 1 card on the field.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Banish this card (until the End Phase), and if you do, Special Summon 1 LIGHT or" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Standby Phase: You can draw cards equal to the number of different Monster Types in your GY, then place cards from your hand on the bottom of the Deck in any order, equal to the number of cards you drew.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
