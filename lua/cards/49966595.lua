-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49966595, "Graydle Parasite", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When an opponent's monster declares a direct attack: You can Special Summon 1 \"Graydle\" monster from your Deck in Attack Position, if you control no monsters. When a \"Graydle\" monster you control declares a direct attack: You can target 1 monster in your opponent's Graveyard; Special Summon that tar",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) and #g:monsters(g.player) == 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
