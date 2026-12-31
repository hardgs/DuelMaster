-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98446407, "Hand of Nephthys", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute this card and 1 other monster; Special Summon 1 \"Sacred Phoenix of Nephthys\" from your hand or Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "sacred phoenix of nephthys" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
