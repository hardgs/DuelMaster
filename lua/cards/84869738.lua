-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84869738, "Supreme Rage", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control \"Supreme King Z-ARC\": Destroy as many monsters you control as possible, except \"Supreme King Z-ARC\", and if you do, Special Summon up to 4 \"Supreme King Dragon\" monsters with different names from your hand, Deck, Extra Deck, and/or GY, ignoring their Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "supreme king dragon" }, race = "Dragon", kind = "monster" }, n = { min = 4, max = 4 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your GY, then target 1 \"Supreme King Dragon\" Xyz Monster you control; attach 2 \"Supreme King Dragon\" monsters to it as materials, from your GY and/or face-up from your Extra Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "supreme king dragon" }, race = "Dragon", kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
