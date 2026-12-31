-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6511113, "Traptrix Rafflesia", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by Trap effects while it has Xyz Material.",
    props = { "indestructible_effect" },
  }
  c:continuous{
    range = { "monster" },
    description = "\"Traptrix\" monsters you control, except \"Traptrix Rafflesia\", cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { " monsters you control, except " }, kind = "monster" }, t, g) end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 Xyz Material from this card and send 1 \"Hole\" Normal Trap Card that meets its activation conditions from your Deck to the Graveyard; this effect becomes that Trap Card's effect when that card is activated.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "hole" }, kind = "trap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
