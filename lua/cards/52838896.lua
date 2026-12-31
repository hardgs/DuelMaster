-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52838896, "Summoning Swarm", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target Level 4 or lower \"Battlewasp\" monsters in your GY, up to the number of monsters your opponent controls; Special Summon them. You cannot Special Summon monsters from the Extra Deck the turn you activate this card, except Insect monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { names = { "battlewasp" }, kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
