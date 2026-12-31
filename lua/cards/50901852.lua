-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50901852, "Gizmek Inaba, the Hopping Hare of Hakuto", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal Summoned: You can Special Summon 1 Machine monster whose ATK equals its own DEF from your hand in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Machine", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target 1 Machine monster you control whose ATK equals its own DEF; this turn, you cannot declare attacks, except with that monster, also its ATK/DEF become the combined original ATK of all Machine monsters you currently control whose ATK equals their own D",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Machine", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
