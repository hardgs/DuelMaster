card(42703248, "Giant Trunade", function(c)
  local function others(g)
    return g:cards{ player = "both", location = {"spell", "field"}, filter = function(x) return x ~= g.card end }
  end
  c:activate{
    description = "Return all other Spell/Trap Cards on the field to the hand.",
    condition = function(g) return #others(g) > 0 end,
    operation = function(g) g:toHand(others(g)) end,
  }
end)
