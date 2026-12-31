-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45659520, "Evil HERO Sinister Necrom", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; Special Summon 1 \"Evil HERO\" monster from your hand or Deck, except \"Evil HERO Sinister Necrom\".",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "evil hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
