-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30500113, "Raidraptor - Return", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Raidraptor\" monster you control is destroyed by battle: Target 1 \"Raidraptor\" monster in your Graveyard; add it to your hand. If a face-up \"Raidraptor\" monster(s) you control is destroyed by card effect: You can banish this card from your Graveyard; add 1 \"Raidraptor\" card from your Deck to yo",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ names = { "raidraptor" }, kind = "monster" }, g.event.card, g)) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "raidraptor" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "raidraptor" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
