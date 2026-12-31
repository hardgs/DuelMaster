-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32671443, "Doctor D", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banish 1 \"Destiny HERO\" monster from your GY; add to your hand or Special Summon 1 \"Destiny HERO\" monster from your GY.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "destiny hero" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "destiny hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can banish this card from your GY, then target 2 \"Destiny HERO\" monsters you control; choose 1 of those monsters, its ATK becomes the other monster's ATK, until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "destiny hero" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
