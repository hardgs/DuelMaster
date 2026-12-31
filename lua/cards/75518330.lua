-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75518330, "Barian's Hope", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Umbral Horror\" monster or 1 \"Masquerade\" Xyz Monster from your hand or GY, then you can make the Levels of all \"Umbral Horror\" monsters you control the same as 1 \"Umbral Horror\" monster in your field or GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "umbral horror", "masquerade" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target 1 Xyz Monster you control; attach 1 \"Number\" Xyz Monster from your Extra Deck or GY to it.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
