-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51435705, "Chronomaly Crystal Skull", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a face-up \"Chronomaly\" monster: You can discard this card to the Graveyard; add 1 \"Chronomaly\" monster from your Deck or Graveyard to your hand, except \"Chronomaly Crystal Skull\".",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "chronomaly" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
