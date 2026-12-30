card(40619825, "Axe of Despair", function(c)
  local function candidates(g)
    return g:cards{ player = "both", location = "monster", faceUp = true }
  end
  c:activate{
    description = "Equip to 1 face-up monster. It gains 1000 ATK. If this card is sent to the Graveyard from the field, place it on top of your Deck.",
    condition = function(g) return #candidates(g) > 0 end,
    target = function(g)
      local t = g:selectTargets{ from = candidates(g), title = "Select 1 monster to equip" }
      return #t > 0
    end,
    operation = function(g)
      local t = g.targets
      if #t > 0 then g:setFlag(g.card, "equip", t[1].uid) else g:destroy(g.card) end
    end,
  }
  c:continuous{
    range = {"spell"}, stat = {atk = 1000},
    appliesTo = function(g, t) return t.uid == g:flag(g.card, "equip") end,
  }
  -- the equipped monster left the field: destroy this card
  c:trigger{
    event = "left_field", range = {"spell"}, mandatory = true,
    condition = function(g) return g.event.card.uid == g:flag(g.card, "equip") end,
    operation = function(g) g:destroy(g.card) end,
  }
  c:trigger{
    event = "sent_to_grave", range = {"grave"}, mandatory = true,
    condition = function(g) return g.event.card == g.card and g.event.from == "spell" end,
    operation = function(g) g:toDeck(g.card, {position = "top"}) end,
  }
end)
