-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33609093, "Ancient Warriors Saga - Borrowing of Arrows", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 face-up monster your opponent controls and 1 \"Ancient Warriors\" monster you control; until the end of this turn, halve that opponent's monster's ATK, and if you do, add that lost ATK to your monster (even if this card leaves the field).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "ancient warriors" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY while you control \"Ancient Warriors\" monsters with 2 or more different Attributes: You can place 1 \"Ancient Warriors\" Continuous Spell/Trap from your hand or Deck face-up on your field, except \"Ancient Warriors Saga - Borrowing of Arrows\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
