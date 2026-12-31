-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28273805, "Six Strike - Double Assault", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Apply 1 of these effects, or if you control 2 or more \"Six Samurai\" monsters, you can apply both effects in sequence.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Six Samurai\" monster with 2000 or less ATK from your hand or G", "Change 1 monster your opponent controls with 2000 or less ATK to face-down Defen" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "six samurai" }, kind = "monster", atkMax = 2000 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", atkMax = 2000 }, n = { min = 1, max = 1 } }, pos = "facedown" })
      end
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your Main Phase: You can banish this card from your GY, then target 1 \"Six Samurai\" monster in your GY; add it to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "six samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
