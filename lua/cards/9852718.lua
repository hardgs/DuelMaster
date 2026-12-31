-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9852718, "Break Away", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During your opponent's Battle Phase: Send 1 Spell from your hand to the GY; end the Battle Phase, then face-up monsters currently on the field have their effects negated until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { kind = "spell" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
