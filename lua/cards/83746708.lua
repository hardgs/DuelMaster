card(83746708, "Mage Power", function(c)
  local function candidates(g)
    return g:cards{ player = "both", location = "monster", faceUp = true }
  end
  c:activate{
    description = "Equip to 1 face-up monster. It gains 500 ATK/DEF for each Spell/Trap you control.",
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
    range = {"spell"}, stat = {
      atk = function(g, t) return 500 * #g:spellTraps(g.player) end,
      def = function(g, t) return 500 * #g:spellTraps(g.player) end,
    },
    appliesTo = function(g, t) return t.uid == g:flag(g.card, "equip") end,
  }
  -- the equipped monster left the field: destroy this card
  c:trigger{
    event = "left_field", range = {"spell"}, mandatory = true,
    condition = function(g) return g.event.card.uid == g:flag(g.card, "equip") end,
    operation = function(g) g:destroy(g.card) end,
  }
end)
