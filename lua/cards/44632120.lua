-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44632120, "Kuribah", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Kuriboh\" card.)\nWhen this card, or another \"Kuriboh\" monster, you control is destroyed by battle: You can Special Summon 1 monster with 300 ATK/200 DEF from your Deck, except \"Kuribah\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atk = 300 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card you control and 1 each of \"Kuribee\", \"Kuriboo\", \"Kuribeh\" and \"Kuriboh\" from your hand and/or field; Special Summon 1 \"Kuribabylon\" from your hand, Deck, or GY.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "kuribabylon" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
