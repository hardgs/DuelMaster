card(72302403, "Swords of Revealing Light", function(c)
  c:activate{
    stays = true,
    description = "Flip all your opponent's monsters face-up. They cannot attack for 3 turns.",
    operation = function(g)
      for _, m in ipairs(g:monsters(g.opponent)) do
        if m.faceDown then g:flipFaceUp(m) end
      end
      g:setFlag(g.card, "turns", 0)
    end,
  }
  c:continuous{
    range = {"spell"}, props = {"cannot_attack"},
    appliesTo = function(g, t) return t.controller ~= g.player and t.location == "monster" end,
  }
  c:trigger{
    event = "turn_end", range = {"spell"}, mandatory = true,
    description = "After your opponent's 3rd End Phase, destroy this card.",
    condition = function(g) return g.event.player == g.opponent end,
    operation = function(g)
      local n = (g:flag(g.card, "turns") or 0) + 1
      g:setFlag(g.card, "turns", n)
      if n >= 3 then g:destroy(g.card) end
    end,
  }
end)
