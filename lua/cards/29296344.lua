-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29296344, "Quadborrel Dragon", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 card, then target 1 face-up monster on the field; you cannot Special Summon Link-2 or lower monsters from the Extra Deck for the rest of this turn, also destroy the targeted monster, then if it was a Link Monster, you can Special Summon any number of \"Rokket\" monsters with differen",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "rokket" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
