-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18016631, "Chaos Barian's Change", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Target 1 \"Masquerade\" Xyz Monster you control; Special Summon from your Extra Deck, 1 \"Number\" monster that is 1 Rank higher or 2 Ranks lower than that monster you control, by using it as material (this is treated as an Xyz Summon, transfer its materials).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "masquerade" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY, then target 3 \"Umbral Horror\" monsters and/or \"Masquerade\" Xyz Monsters in your GY; place them on the bottom of the Deck in any order, then draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "umbral horror", "masquerade" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
