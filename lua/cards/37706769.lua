-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37706769, "The Executor of the Underworld - Pluto", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"The Agent\" card.)\nOnce per turn: You can banish 1 monster from your GY, then target 1 Effect Monster on the field; change it to face-down Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; add 1 \"The Sanctuary in the Sky\" from your Deck or GY to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "the sanctuary in the sky" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
