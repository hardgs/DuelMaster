-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59712426, "Arcana Force XV - The Fiend", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card; add 1 \"Light Barrier\" from your Deck or GY to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "light barrier" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Summoned: Toss a coin and this card gains the appropriate effect.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Heads: When an attack is declared involving this card: You can target 1 monster ", "Tails: If an attack is declared involving this card: Destroy all monsters on the" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
