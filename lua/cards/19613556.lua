card(19613556, "Heavy Storm", function(c)
  local function others(g)
    return g:cards{ player = "both", location = {"spell", "field"}, filter = function(x) return x ~= g.card end }
  end
  c:activate{
    description = "Destroy all other Spell/Trap Cards on the field.",
    condition = function(g) return #others(g) > 0 end,
    operation = function(g) g:destroy(others(g)) end,
  }
end)
