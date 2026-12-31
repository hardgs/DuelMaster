-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29439831, "Morgana the Witch of Eyes", function(c)
  c:ignition{
    range = { "grave" },
    description = "(This card is always treated as a \"Morganite\" card.)\nWhen an opponent's monster declares an attack: You can banish 1 \"Morganite\" Spell from your GY; negate that attack.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "morganite" }, kind = "spell" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can add 1 \"Morganite\" Spell from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "morganite" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
