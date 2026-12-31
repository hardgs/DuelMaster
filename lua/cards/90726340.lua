-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90726340, "Queen Dragun Djinn", function(c)
  c:continuous{
    range = { "monster" },
    description = "Dragon-Type monsters you control cannot be destroyed by battle, except \"Queen Dragun Djinn\".",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Dragon", kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card to target 1 Level 5 or higher Dragon-Type monster in your Graveyard; Special Summon that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Dragon", kind = "monster", levelMin = 5 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
