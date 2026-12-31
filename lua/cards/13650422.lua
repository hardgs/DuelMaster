-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13650422, "Evil HERO Adusted Gold", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card; add 1 \"Dark Fusion\", or 1 card that specifically lists \"Dark Fusion\" in its text, from your Deck to your hand, except \"Evil HERO Adusted Gold\".",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dark fusion" }, isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
