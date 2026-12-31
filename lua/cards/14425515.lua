-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14425515, "Infernity Doom Slinger", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Special Summon 1 Fiend monster from your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Fiend", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "hand", "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have no cards in your hand (Quick Effect): You can banish this card from your GY; your opponent chooses 1 of these effects for you to apply.",
    condition = function(g) return #g:hand(g.player) == 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Reveal the top card of your Deck, and if it is a monster, your opponent takes an", "You take no effect damage this turn." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 4000, who = "me" })
      end
    end,
  }
end)
