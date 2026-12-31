-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1969506, "Puppet Ritual", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent's Life Points are at least 2000 higher than yours: You can target 2 Level 8 \"Gimmick Puppet\" monsters in your Graveyard; Special Summon those targets. You cannot conduct your Battle Phase the turn you activate this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gimmick puppet" }, kind = "monster", level = 8 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
