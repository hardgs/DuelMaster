-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88210105, "Cloudian Aerosol", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Discard 1 \"Cloudian\" monster, then target 1 face-up monster on the field; place Fog Counters on that target equal to its Level.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "cloudian" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Fog", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card and 1 \"Cloudian\" monster from your GY; Special Summon 1 \"Cloudian\" monster from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cloudian" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
