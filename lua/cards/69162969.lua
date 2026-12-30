card(69162969, "Lightning Vortex", function(c)
  local function faceUp(x) return x.faceUp end
  c:activate{
    description = "Discard 1 card: destroy all face-up monsters your opponent controls.",
    condition = function(g) return #g:hand(g.player) >= 2 and #g:monsters(g.opponent, faceUp) > 0 end,
    cost = function(g)
      local d = g:selectCards{ from = g:hand(g.player), title = "Discard 1 card" }
      if #d == 0 then return false end
      g:discard(d, {reason = "cost"})
    end,
    operation = function(g) g:destroy(g:monsters(g.opponent, faceUp)) end,
  }
end)
