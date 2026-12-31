-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53046408, "Emergency Provisions", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send any number of other Spell/Trap Cards you control to the Graveyard; gain 1000 LP for each card sent to the Graveyard this way.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { kind = "spelltrap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
