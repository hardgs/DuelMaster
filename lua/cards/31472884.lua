-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31472884, "Unified Front", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Discard 1 monster, then target 1 face-up monster on the field; its ATK and DEF becomes the discarded monster's ATK and DEF, until the end of this turn. Monsters you control cannot attack directly during the turn you activate this card.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
