-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23857661, "Bujingi Fox", function(c)
  c:quick{
    range = { "hand", "grave" },
    speed = 2,
    description = "You can banish this card from your Graveyard and send 1 \"Bujin\" monster from your hand to the Graveyard; you take no damage this turn.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "bujin" }, kind = "monster" } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
