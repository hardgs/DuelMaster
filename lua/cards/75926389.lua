-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75926389, "A-to-Z Energy Load", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect: Draw cards equal to the number of Level 8 or higher LIGHT Machine Fusion Monsters you control.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Standby Phase: You can banish this card from your GY; shuffle up to 6 of your banished LIGHT Machine monsters into the Deck, including a Union monster.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = { race = "Machine", attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 6 } }, pos = "shuffle" })
    end,
  }
end)
