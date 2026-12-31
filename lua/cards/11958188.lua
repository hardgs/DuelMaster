-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11958188, "Bujingi Raven", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "battle_destroyed",
    description = "When a \"Bujin\" monster you control is destroyed by battle with an opponent's monster and sent to your Graveyard: You can send this card from your hand to the Graveyard; destroy that opponent's monster.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ names = { "bujin" }, kind = "monster" }, g.event.card, g)) end,
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
