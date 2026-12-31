-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97526666, "Planet Pathfinder", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; add 1 Field Spell Card from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell", isFieldSpell = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
