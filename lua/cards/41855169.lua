-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41855169, "Jowgen the Spiritualist", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard 1 random card from your hand to the Graveyard; destroy all Special Summoned monsters on the field.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
