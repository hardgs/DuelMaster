-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11962031, "Salamangreat of Fire", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 Level 4 or lower \"Salamangreat\" monster from your Deck to your hand, except \"Salamangreat of Fire\", also you cannot Special Summon monsters for the rest of this turn, except FIRE monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "salamangreat" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the start of the Damage Step, if a Cyberse monster you control battles: You can banish this card from your GY; destroy that monster you control.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
