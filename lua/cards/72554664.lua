-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72554664, "Light of the Branded", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 Fusion Monster on the field or in either GY; return it to the Extra Deck, then you can Special Summon 1 \"Fallen of Albaz\" from your GY to your field and 1 monster from your opponent's GY to their field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "opponent", where = "grave", filter = { names = { "fallen of albaz" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
