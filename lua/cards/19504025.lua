-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19504025, "Enneacraft Reset", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Place 1 \"Enneapolis\" from your Deck or GY, face-up in your Field Zone, or if you control \"Enneapolis\", you can negate the effects of face-up cards your opponent controls, up to the number of cards in your Pendulum Zones, instead. If your opponent activates a card or effect, while this card is in you",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "enneacraft" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "facedown" })
    end,
  }
end)
