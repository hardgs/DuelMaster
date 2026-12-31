-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23912837, "Resh Shaddoll Incarnation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Target 1 \"Shaddoll\" monster in your GY; Special Summon it in face-up or face-down Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "shaddoll" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card and 1 \"Shaddoll\" card from your GY, then activate 1 of these effects; \u{25cf} Change 1 face-down monster you control to face-up Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Change 1 face-up monster you control to face-down Defense Position." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
      end
    end,
  }
end)
