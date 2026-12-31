-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68159562, "Madolche Promenade", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Target 1 face-up card your opponent controls and 1 \"Madolche\" monster you control or in your GY; negate the effects of that opponent's card until the end of this turn, and if you do, return your monster to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { names = { "madolche" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "end_turn" })
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY, then target 1 \"Madolche\" Xyz Monster you control; attach 1 \"Madolche\" monster from your hand, Deck, or GY, to it as material.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "madolche" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
