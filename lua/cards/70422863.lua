-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70422863, "Hexatellarknight", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each \"tellarknight\" Xyz Monster gains 200 ATK and DEF for each Xyz Material attached to it. When a \"tellarknight\" Xyz Monster you control is targeted for an attack: You can send 1 \"tellarknight\" card from your hand to the Graveyard; negate that attack.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "tellarknight" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
