-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75780818, "Dyna Tank", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When a card or effect is activated that targets this 1 card on the field (and no other cards) (Quick Effect): You can target 1 other card on the field that would be an appropriate target; that card or effect now targets the new target.",
    condition = function(g) return (g.chainLink ~= nil) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card in its owner's possession is destroyed by an opponent's card: You can Special Summon 1 Dinosaur monster from your GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Dinosaur", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
