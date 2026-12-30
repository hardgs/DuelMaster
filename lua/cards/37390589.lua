card(37390589, "Kunai with Chain", function(c)
  local function pool(g)
    return g:cards{ player = "both", location = "monster", faceUp = true, filter = function(x) return x.position == "attack" end }
  end
  c:activate{
    range = {"set"}, speed = 2,
    description = "Target 1 face-up Attack Position monster; change it to Defense Position.",
    condition = function(g) return #pool(g) > 0 end,
    target = function(g)
      local t = g:selectTargets{ from = pool(g), title = "Select 1 monster to switch to Defense Position" }
      return #t > 0
    end,
    operation = function(g)
      local t = g.targets
      if #t > 0 then g:changePosition(t[1], "defense") end
    end,
  }
end)
