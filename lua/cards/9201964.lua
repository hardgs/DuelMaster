-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9201964, "D - Fortune", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent declares a direct attack: Banish 1 \"Destiny HERO\" monster from your Graveyard; end the Battle Phase.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "destiny hero" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
