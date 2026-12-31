-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64187086, "Earthbound Immortal Revival", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 card, then target 1 \"Earthbound Immortal\" monster and 1 Field Spell in your GY; add those targets to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "earthbound immortal" }, kind = "spell", isFieldSpell = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
