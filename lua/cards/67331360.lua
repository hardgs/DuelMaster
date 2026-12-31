-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67331360, "Doll House", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Normal Monster in your GY with 0 ATK or DEF, or, if you control \"Princess Cologne\", you can target 2 such monsters instead; Special Summon 1 monster from your Deck with the same name as each target, as a Level 6 DARK monster. When an opponent's monster declares an attack: You can at",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "princess cologne" }, kind = "monster", atk = 0, isNormal = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "DARK", kind = "monster", level = 6 }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
