-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78527720, "Prinzessin", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can Special Summon 1 \"Pumpkin Carriage\" from your hand or Deck, then, if \"Golden Castle of Stromberg\" is in a Field Zone, you can equip 1 \"Glass Slippers\" from your Deck to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "pumpkin carriage" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card inflicts battle damage to your opponent by a direct attack: You can target 1 \"Glass Slippers\" equipped to this card and 1 face-up monster on the field; equip that \"Glass Slippers\" to that target.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "glass slippers" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
