-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44994712, "Predaplant Longinephila", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Predap\" card from your Deck to your hand, except \"Predaplant Longinephila\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "predap" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then activate 1 of these effects; \u{25cf} Place 1 Predator Counter on 1 face-up monster on the field, and if you do, any of those monsters that are Level 2 or higher become Level 1 as long as they have a Predator Counter.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Set 1 \"Polymerization\" from your GY or banishment." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "grave", filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
